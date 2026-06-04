<%@ Page Language="VB" EnableViewState="False" %>
<%@ Import Namespace = "System.Data" %>
<%@ Import Namespace = "System.Data.SQLClient" %>
<script  runat="server">
sub Page_Load
dim dbconn,sql,dbcomm,dbread
        'dbconn = New SqlConnection("Data Source=.\SQLEXPRESS;AttachDbFilename=G:\seoni\App_Data\datasql.mdf;Integrated Security=True;Connect Timeout=30;User Instance=True")
        'dbconn = New SqlConnection("server=67.228.230.27;database=datasql;uid=kuser;password=kaushal123;")
         dbconn = New SqlConnection("server=localhost;database=datasql;uid=kuser;password=82yE6P2;")
sql = "SELECT * FROM staff where depart='chemistry' order by id "
dbcomm = New SqlCommand(sql,dbconn)
dbconn.Open
dbread = dbcomm.ExecuteReader(CommandBehavior.CloseConnection)
customers.DataSource = dbread
customers.DataBind()
dbread.Close()
dbconn.Close()
end sub
</script>
<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN"
"http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<title>Chemistry Deppt.</title>
<link href="stylesheet/style.css" rel="stylesheet" type="text/css">
<link href="stylesheet/smallmenu.css" rel="stylesheet" type="text/css">
<script language="JavaScript" src="stylesheet/smallmenu.js"></script>
<script language="JavaScript" src="valid_js.js"></script>
<script language="JavaScript" type="text/JavaScript">
<!--
function MM_swapImgRestore() { //v3.0
  var i,x,a=document.MM_sr; for(i=0;a&&i<a.length&&(x=a[i])&&x.oSrc;i++) x.src=x.oSrc;
}

function MM_preloadImages() { //v3.0
  var d=document; if(d.images){ if(!d.MM_p) d.MM_p=new Array();
    var i,j=d.MM_p.length,a=MM_preloadImages.arguments; for(i=0; i<a.length; i++)
    if (a[i].indexOf("#")!=0){ d.MM_p[j]=new Image; d.MM_p[j++].src=a[i];}}
}

function MM_findObj(n, d) { //v4.01
  var p,i,x;  if(!d) d=document; if((p=n.indexOf("?"))>0&&parent.frames.length) {
    d=parent.frames[n.substring(p+1)].document; n=n.substring(0,p);}
  if(!(x=d[n])&&d.all) x=d.all[n]; for (i=0;!x&&i<d.forms.length;i++) x=d.forms[i][n];
  for(i=0;!x&&d.layers&&i<d.layers.length;i++) x=MM_findObj(n,d.layers[i].document);
  if(!x && d.getElementById) x=d.getElementById(n); return x;
}

function MM_swapImage() { //v3.0
  var i,j=0,x,a=MM_swapImage.arguments; document.MM_sr=new Array; for(i=0;i<(a.length-2);i+=3)
   if ((x=MM_findObj(a[i]))!=null){document.MM_sr[j++]=x; if(!x.oSrc) x.oSrc=x.src; x.src=a[i+2];}
}
//-->
</script>
</head>

<body onLoad="MM_preloadImages('menuimage/menu_04.gif','menuimage/menu_06.gif','menuimage/menu_08.gif','menuimage/menu_10.gif','menuimage/menu_12.gif','menuimage/menu_14.gif','menuimage/menu_16.gif','menuimage/menu_18.gif')">
<table width="100%"  border="0" cellspacing="0" cellpadding="0">
  <tr>
    <td class="mainbg" valign="top"><table width="95%"  border="0" cellspacing="0" cellpadding="0" align="center">
      <tr>
        <td style="height:20px; ">&nbsp;</td>
      </tr>
      <tr>
        <td>&nbsp;</td>
      </tr>
      <tr>
        <td><table width="100%"  border="0" cellspacing="0" cellpadding="0">
          <tr>
            <td class="roundbg1">&nbsp;</td>
            <td class="roundbg2" valign="top"><table width="100%"  border="0" cellspacing="0" cellpadding="0">
                    <tr> 
                      <td><div style="margin-top:10px; ">
                        <table width="100%"  border="0" cellspacing="0" cellpadding="0">
                          <tr>
                            <td width="12%" rowspan="2" valign="top" align="center"><img src="images/logo.png" width="100" height="82"></td>
                            <td valign="top"><img src="images/sivnicollage1_04.gif" width="467" height="31"></td>
                          </tr>
                          <tr>
                            <td width="88%">&nbsp;</td>
                          </tr>
                        </table>
                      </div></td>
                    </tr>
                    <tr> 
                      <td><table width="100%" border="0" cellspacing="3" cellpadding="0">
                        <tr align="center">
                          <td width="8%"><a href="index.html" onMouseOut="MM_swapImgRestore()" onMouseOver="MM_swapImage('Image21','','menuimage/menu_04.gif',1)"><img src="menuimage/menu2_04.gif" name="Image21" width="86" height="28" border="0"></a></td>
                          <td width="8%"><a href="about.html" onMouseOut="MM_swapImgRestore()" onMouseOver="MM_swapImage('Image17','','menuimage/menu_06.gif',1)"><img src="menuimage/menu2_06.gif" name="Image17" width="86" height="28" border="0"></a></td>
                          <td width="11%"><a href="mission.html" onMouseOut="MM_swapImgRestore()" onMouseOver="MM_swapImage('Image18','','menuimage/menu_08.gif',1)"><img src="menuimage/menu2_08.gif" name="Image18" width="114" height="28" border="0"></a></td>
                          <td width="15%"><ul id="sddm">
                              <li><a href="academic_staff.aspx" onMouseOut="MM_swapImgRestore()" onMouseOver="MM_swapImage('Image28','','menuimage/menu_10.gif',1)"><img src="menuimage/menu2_10.gif" alt="Academic Staff" name="Image28" width="141" height="28" border="0"></a> </li>
                          </ul></td>
                          <td width="11%"><ul id="sddm">
                              <li><a href="#" onMouseOut="mclosetime();MM_swapImgRestore()" onMouseOver="mopen('m2');MM_swapImage('Image20','','menuimage/menu_12.gif',1)"><img src="menuimage/menu2_12.gif" name="Image20" width="114" height="28" border="0"></a>
                                  <div id="m2" onmouseover="mcancelclosetime()" onmouseout="mclosetime()"> 
                                    <a href="d_cs_and_engg.aspx">CS &amp; ENGG</a> 
                                    <a href="d_civil.aspx">CIVIL</a> <a href="d_electrical.aspx">ELECTICAL</a> 
                                    <a href="d_machnical.aspx">MECHNICAL</a><a href="workshop_deppt.aspx">WORKSHOP 
                                    DEPPT.</a><a href="Physics_deppt.aspx">PHYSICS DEPPT.</a> <a href="Chemistry_deppt.aspx">CHEMISTRY DEPPT.</a> </div>
                              </li>
                          </ul></td>
                          <td width="11%"><a href="training.html" onMouseOut="MM_swapImgRestore()" onMouseOver="MM_swapImage('Image22','','menuimage/menu_14.gif',1)"><img src="menuimage/menu2_14.gif" name="Image22" width="114" height="28" border="0"></a></td>
                          <td width="11%"><a href="course.aspx" onMouseOut="MM_swapImgRestore()" onMouseOver="MM_swapImage('Image23','','menuimage/menu_16.gif',1)"><img src="menuimage/menu2_16.gif" name="Image23" width="114" height="28" border="0"></a></td>
                          <td width="11%"><a href="contact.aspx" onMouseOut="MM_swapImgRestore()" onMouseOver="MM_swapImage('Image24','','menuimage/menu_18.gif',1)"><img src="menuimage/menu2_18.gif" name="Image24" width="114" height="28" border="0"></a></td>
                        </tr>
                      </table></td>
                    </tr>
                    <tr> 
                      <td> <div style="margin-top:10px; "> 
                          <table width="100%"  border="0" cellspacing="0" cellpadding="0">
                            <tr> 
                              <td width="240" align="center" valign="top"><table width="214"  border="0" cellspacing="0" cellpadding="0">
                                		  <tr> 
                                    <td width="242" class="left_navi_bg" align="center" valign="top">
									<div style="margin-left:5px; ">
									  <table width="100%"  border="0" cellspacing="0" cellpadding="0">
                                        <tr>
                                          <td class="left_link"><div align="left" class="left_menu" >
                                              <table width="95%"  border="0" cellspacing="0" cellpadding="0">
                                                <tr>
                                                  <td width="10%" align="center"><img src="images/arrow.gif" width="11" height="10"></td>
                                                  <td width="90%"><a href="http://www.mp.nic.in/popup.htm?http://www.rgtudiploma.com/ResultIndex.aspx">Result</a></td>
                                                </tr>
                                              </table>
                                          </div></td>
                                        </tr>
                                        <tr>
                                          <td class="left_link1"><div align="left" class="left_menu">
                                              <table width="95%"  border="0" cellspacing="0" cellpadding="0">
                                                <tr>
                                                  <td width="10%" align="center"><img src="images/arrow.gif" width="11" height="10"></td>
                                                  <td width="90%"><a href="our_links.html">Important link</a></td>
                                                </tr>
                                              </table>
                                          </div></td>
                                        </tr>
                                        <tr>
                                          <td class="left_link2"><div align="left" class="left_menu">
                                              <table width="95%"  border="0" cellspacing="0" cellpadding="0">
                                                <tr>
                                                  <td width="10%" align="center"><img src="images/arrow.gif" width="11" height="10"></td>
                                                  <td width="90%"><a href="http://www.mp.nic.in/popup.htm?http://www.mptechedu.org/mptech/index.asp">Technical Education</a></td>
                                                </tr>
                                              </table>
                                          </div></td>
                                        </tr>
                                      </table>
									</div></td>
                                  </tr>
                                  <tr> 
                                    <td>&nbsp;</td>
                                  </tr>
                                  <tr> 
                                    <td class="login">  <form action="login.aspx" name="logform" method="post" autocomplete="off"  onSubmit="return regformvalidation();">
                                        <table width="100%"  border="0" cellspacing="5" cellpadding="0">
                                          <tr> 
                                            <td width="46%"><img src="images/collage1_18.gif" width="81" height="14"></td>
                                            <td width="54%"><input name="username" type="text"  size="12" AUTOCOMPLETE=OFF></td>
                                          </tr>
                                          <tr> 
                                            <td><img src="images/sivnicollage_21.gif" width="81" height="13"></td>
                                            <td><input name="password" type="password" autocomplete="off" size="12"></td>
                                          </tr>
                                          <tr> 
                                            <td><input type="hidden" name="acc" value="login"></td>
                                            <td><input name="Submit" type="submit" value="Login"></td>
                                          </tr>
                                        </table>
                                      </form></td>
                                  </tr>
                                </table></td>
                              <td align="center" bgcolor="#999933">&nbsp;</td>
                              <td width="750" align="center"><object 
                  codebase=http://download.macromedia.com/pub/shockwave/cabs/flash/swflash.cab#version=7,0,19,0 
                  height=269 width=735 
                  classid=clsid:D27CDB6E-AE6D-11cf-96B8-444553540000>
                                <param name="movie" value="finalbuilding.swf">
                                <param name="quality" value="High">
                                <param name="wmode" value="Transparent">
                                <param name="_cx" value="19447">
                                <param name="_cy" value="7117">
                                <param name="FlashVars" value="">
                                <param name="Src" value="crcb/kkd.swf">
                                <param name="Play" value="-1">
                                <param name="Loop" value="-1">
                                <param name="SAlign" value="">
                                <param name="Menu" value="-1">
                                <param name="Base" value="">
                                <param name="AllowScriptAccess" value="">
                                <param name="Scale" value="ShowAll">
                                <param name="DeviceFont" value="0">
                                <param name="EmbedMovie" value="0">
                                <param name="BGColor" value="">
                                <param name="SWRemote" value="">
                                <param name="MovieData" value="">
                                <param name="SeamlessTabbing" value="1">
                                <param name="Profile" value="0">
                                <param name="ProfileAddress" value="">
                                <param name="ProfilePort" value="0">
                                <embed src="finalbuilding.swf" 
                  quality="high" 
                  pluginspage="http://www.macromedia.com/go/getflashplayer" 
                  type="application/x-shockwave-flash" wmode="transparent" 
                  height="269" width="735"></embed>
                              </object></td>
                            </tr>
                          </table>
                        </div></td>
                    </tr>
                    <tr> 
                      <td><div style=" border-bottom:1px solid #d2e3ef;">&nbsp;</div></td>
                    </tr>
                    <tr> 
                      <td>&nbsp;</td>
                    </tr>
                    <tr> 
                      <td align="left" style="border:1px solid #9bbdd6;"><table width="98%" border="0" cellspacing="6" cellpadding="0">
                          <tr> 
                            <td width="77%" valign="top"><table width="660" border="0" cellspacing="0" cellpadding="0">
                                <tr> 
                                  <td width="20" bgcolor="#d7eaf8"><img src="images/sivnicollage_27.gif" width="20" height="22"></td>
                                  <td width="533" class="mainhead" style="background-color:#d7eaf8; " align="left">About Department :- </td>
                                  <td width="97"><img src="images/sivnicollage_30.gif" width="97" height="22"></td>
                                </tr>
                              </table></td>
                            <td width="23%" rowspan="3" valign="top"><img src="images/chemistry.gif" width="216" height="159"></td>
                          </tr>
                        
                          <tr> 
                            <td class="para" valign="top" align="left">
							<ul>	<li>YEAR OF ESTABLISHMENT: - 1964
</li>
                             </ul>
                            </td>
                          </tr>
						    <tr>
                            <td align="left" valign="top" class="para"><p align="center"><strong>MR. S.S. BAGHEL <br>
I/c HOD CHEMISTRY  
                            </strong></p>
							<p align="justify">The aim of this course is to import intensive and extensive knowledge of the subject so that student can understand and implement the role of chemistry in the filed of engineering and technology.</p>
							<p><strong>NAME OF LAB:- Chemistry  lab  :-</strong></p>
							<p class="para"><table width="500"  border="0" cellspacing="0" cellpadding="0" align="center" class="para">
  <tr>
    <td>01.</td>
    <td>In charge: - </td>
    <td>Mr. S S Baghel </td>
  </tr>
  <tr>
    <td>02.</td>
    <td>Lab Tech.:- </td>
    <td>Shri M R hedau  </td>
  </tr>
  <tr>
    <td>03.</td>
    <td>VI class employ :-</td>
    <td>Smt. Champa sirsam</td>
  </tr>
</table>
</p>
							</td>
                          </tr>
                        </table></td>
                    </tr>
					 <tr>
                      <td>&nbsp;</td>
                    </tr>
                  <tr> 
                      <td align="left" style="border:1px solid #9bbdd6;"><table width="98%" border="0" cellspacing="6" cellpadding="0">
                          <tr> 
                            <td width="77%" valign="top" align="left"><table width="660" border="0" cellspacing="0" cellpadding="0">
                                <tr> 
                                  <td width="20" bgcolor="#d7eaf8"><img src="images/sivnicollage_27.gif" width="20" height="22"></td>
                                  <td width="533" class="mainhead" style="background-color:#d7eaf8; " align="left">Cources :- </td>
                                  <td width="97"><img src="images/sivnicollage_30.gif" width="97" height="22"></td>
                                </tr>
                              </table></td>
                            <td width="23%" valign="top" align="center">&nbsp;</td>
                          </tr>
                          <tr> 
                            <td colspan="2" valign="top" class="para">&nbsp;</td>                          
                          </tr>
                        </table></td>
                    </tr>
                    <tr>
                      <td>&nbsp;</td>
                    </tr>
                  <tr> 
                      <td align="center" style="border:1px solid #9bbdd6;"><table width="98%" border="0" cellspacing="0" cellpadding="0">
                          <tr> 
                            <td colspan="2" valign="top" align="left"><table width="100%"  border="0" cellspacing="2" cellpadding="0">
                              <tr>
                                <td align="left"><table width="660" border="0" cellspacing="0" cellpadding="0">
                                  <tr>
                                    <td width="20" bgcolor="#d7eaf8"><img src="images/sivnicollage_27.gif" width="20" height="22"></td>
                                    <td width="533" class="mainhead" style="background-color:#d7eaf8; " align="left">Staff Detail :- </td>
                                    <td width="97"><img src="images/sivnicollage_30.gif" width="97" height="22"></td>
                                  </tr>
                                </table></td>
                              </tr>
                              <tr>
                                  <td class="para" valign="top" align="left"><form runat="server">
                                      <asp:Repeater id="customers" runat="server">
<HeaderTemplate>
<table class="ntext"  width="100%"  border="1" cellpadding="1" >
                                      <tr> 
                                        
                                        <td><strong>Name of Employee</strong></td>
                                        <td><strong>Designation</strong></td>
                                        <td><strong>Qualification</strong></td>
                                        <td><strong>Contact No.</strong></td>
                                        <td><strong>Email</strong></td>
                                      </tr>
                                      </HeaderTemplate>

<ItemTemplate>
                                        <tr> 
                                         
                                          <td> 
                                            <%#Container.DataItem("name")%>
                                          </td>
                                          <td> 
                                            <%#Container.DataItem("desig")%>
                                          </td>
                                          <td> 
                                            <%#Container.DataItem("qual")%>
                                          </td>
                                          <td> 
                                            <%#Container.DataItem("contact")%>
                                          </td>
                                          <td> 
                                            <%#Container.DataItem("email")%>
                                          </td>
                                        </tr>
                                      </ItemTemplate>

<FooterTemplate>
</table>
</FooterTemplate>

</asp:Repeater>
</form></td>
                              </tr>
                            </table></td>
                          </tr>
                        </table></td>
                    </tr>
                    <tr>
                      <td>&nbsp;</td>
                    </tr>
                  
                    <tr> 
                      <td>&nbsp;</td>
                    </tr>
                  </table></td>
            <td class="roundbg3">&nbsp;</td>
          </tr>
          <tr>
            <td width="2%" class="roundbg7">&nbsp;</td>
            <td width="96%" class="roundbg6">&nbsp;</td>
            <td width="2%" class="roundbg5">&nbsp;</td>
          </tr>
        </table></td>
      </tr>
	     <tr>
          <td align="center" class="para" height="35"><table width="80%"  border="0" cellspacing="0" cellpadding="0" align="center">
            <tr>
              <td align="center">All Right Reserved &copy; 2010 <br>
Developed By : <strong>Maa Guru Technology</strong> </td>
            </tr>
          </table></td>
      </tr>

    </table></td>
  </tr>
</table>
</body>
</html>
