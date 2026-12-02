#first
program= scan("src/aoc2026/day02/day02.txt", quiet = TRUE,what = character())

robot_length=function(program,path="roygbv"){
  start="r"
  total=0
  for (i in strsplit(program, "")[[1]]) { 
    start_pos=as.integer(regexpr(paste0(start,"[^",start,"]*$"), path))
    current=i
    current_pos=as.integer(regexpr(paste0(i,"[^",i,"]*$"), path))
    result=current_pos-start_pos
    if(result<0){
      result=result+6
    }
    if(result==0){
      result=6
    }
    total=total+result
    start=i
  }
  return(total)
  
}

answer_1=robot_length(program)

### 2

robot_program_reorder=function(program){
 first  <- "r"
 second <- "v"
 third  <- "b"
 fourth <- "g"
 fifth  <- "y"
 six    <- "o"
 
 symbol_order <- c(first, second, third, fourth, fifth, six)
 chars <- strsplit(program, "")[[1]]
 
 chars[order(match(chars, symbol_order))]
 
 new_program=paste(chars[order(match(chars, symbol_order))], collapse = "")
 return(new_program)
 
}

reordered=robot_program_reorder(program)
answer_2=robot_length(reordered)
  