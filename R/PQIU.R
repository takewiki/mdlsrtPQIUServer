

#' 处理逻辑
#'
#' @param input 输入
#' @param output 输出
#' @param session 会话
#' @param dms_token 口令
#' @param erp_token 口令
#'
#' @return 返回值
#' @export
#'
#' @examples
#' PQIUpdateServer()
PQIUpdateServer <- function(input,output,session,dms_token,erp_token) {
  text_flie_PQIU = tsui::var_file('text_flie_PQIU')


  shiny::observeEvent(input$btn_PQIU_Up,{
    if(is.null(text_flie_PQIU())){

      tsui::pop_notice('请先上传文件')
    }
    else{
      filename=text_flie_PQIU()
      data <- readxl::read_excel(filename, col_types = c("text","text","text","numeric","numeric","text","text"))



      data = as.data.frame(data)

      data = tsdo::na_standard(data)


      tsda::db_writeTable2(token  = erp_token,table_name = 'rds_srt_src_t_PQIU_input',r_object = data,append = TRUE)

      mdlsrtPQIUPkg::PQIUpdate(erp_token = erp_token)



      tsui::pop_notice('上传成功')



    }

  })






}



#' 处理逻辑
#'
#' @param input 输入
#' @param output 输出
#' @param session 会话
#' @param erp_token 口令
#'
#' @return 返回值
#' @export
#'
#' @examples
#' PQIUServer()
PQIUServer <- function(input,output,session,dms_token,erp_token) {

  PQIUpdateServer(input = input,output = output,session=session,dms_token= dms_token,erp_token=erp_token)
}









