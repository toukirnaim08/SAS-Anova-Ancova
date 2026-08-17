/* cap input rows for the captured run */
options obs=100;
/* the original repo's script points mydata at a local SAS Studio library;
 * here it's just WORK so the bundle is self-contained */
libname mydata (work);
