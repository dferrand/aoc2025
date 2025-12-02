**free

dcl-s position int(10) inz(50); // Current lock position
dcl-s zeroCount uns(10) inz(0); // Count of stop on zero

dcl-s line varchar(100); // Line from input file
dcl-s value int(10);     // value read from file

exec sql declare c1 cursor for
  select varchar(line, 100) from table(qsys2.ifs_read_utf8( path_name => 'aoc25011.input'));

exec sql open c1;

// Read first line
exec sql fetch c1 into :line;
dow sqlcode = 0;
value = %int(%subst(line:2));

if %subst(line:1:1) = 'L';
  position -= value;
else;
  position += value;
endif;

// Normalize position to 0-99
position = %rem(position: 100);
if position < 0;
  position += 100;
endif;

// Check if position is zero
if position = 0;
  zeroCount += 1;
endif;

// Read next line
exec sql fetch c1 into :line;
enddo;

snd-msg 'Number of times position 0 was hit: ' + %char(zeroCount);
exec sql close c1;

*inlr = *on;
return;