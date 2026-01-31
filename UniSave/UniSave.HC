#define UNI_MAGIC "HOLY_DAT"

class UniHeader
{
	U8 magic[16];
	U8 class_name[32];
	I64 version;
	I64 data_size;
	CDate timestamp;
	U8 reserved[16];
};

U0 UniSave(U8 *filename, U8 *data_ptr, I64 size, U8 *class_name, I64 version=1)
{
	I64 total_size = sizeof(UniHeader) + size;
	U8 *buffer = MAlloc(total_size);
	UniHeader *h = buffer;

	MemSet(h, 0, sizeof(UniHeader));
	StrCpy(h->magic, UNI_MAGIC);
	StrCpy(h->class_name, class_name);
	h->version = version;
	h->data_size = size;
	h->timestamp = Now;

	MemCpy(buffer + sizeof(UniHeader), data_ptr, size);
	FileWrite(filename, buffer, total_size);

	Free(buffer);

	"Saved [%s], to %s (%d bytes)\n", class_name, filename, total_size;
}

U8 *UniLoad(U8 *filename, U8 *expect_class=NULL, UniHeader *out_header=NULL)
{
	U8 *buffer = FileRead(filename);
	if(!buffer){
		"Error: File not found -> %s\n", filename;
		return NULL;
	}

	UniHeader *h = buffer;
	if(StrCmp(h->magic, UNI_MAGIC) != 0){
		"Error: Invalid file format (Magic Mismatch)\n";
		Free(buffer);
		return NULL;
	}
	if(expect_class && StrCmp(h->class_name, expect_class) !=0){
		"Error: Type Mismatch! File contains [%s], expected [%s]\n", h->class_name, expect_class;
		Free(buffer);
		return NULL;
	}
	if(out_header){
		MemCpy(out_header, h, sizeof(UniHeader));
	}
	return buffer;
}

U8 *GetPayload(U8 *file_buffer)
{
	if(!file_buffer) return NULL;
	return file_buffer + sizeof(UniHeader);
}