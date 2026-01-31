#include "UniSave.HC";

class MyTest {
	I64 score;
	U8 name[16];
};

MyTest t;
t.score = 666;
StrCpy(t.name, "Terry Davis");

UniSave("::/Home/Test/Test.DAT", &t, sizeof(MyTest), "MyTest");

U8 *ptr = UniLoad("::/Home/Test/Test.DAT", "MyTest");

if(ptr){
	MyTest *t_disk = GetPayload(ptr);
	"Success! Loaded Name: %s\n", t_disk->name;
	"Success! Loaded Score: $ER$%d\n", t_disk->score;

	Free(ptr);
} else {
	"Failed to load!\n";
	Free(ptr);
}