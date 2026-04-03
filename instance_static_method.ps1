#instance methods
#You can't paint the house until it is not build so instance method work only on the object of class

#So one question is how we create objecsts from class using methods
#SO i want to say they don't use instance method they use static method
#Here static methods can be use by only class not object but in python it can be used by both 


#static method eg. place the wall or place the roof to make object like this analogy


[System.Diagnostics.Process] | Get-Member -static

# TypeName: System.Diagnostics.Process

# Name               MemberType Definition
# ----               ---------- ----------
# EnterDebugMode     Method     static void EnterDebugMode()
# Equals             Method     static bool Equals(System.Object objA, System.Object objB)
# GetCurrentProcess  Method     static System.Diagnostics.Process GetCurrentProcess()
# GetProcessById     Method     static System.Diagnostics.Process GetProcessById(int processId, string machineName), static System.Diagnostics.Process GetProcessById(int processId)
# GetProcesses       Method     static System.Diagnostics.Process[] GetProcesses(), static System.Diagnostics.Process[] GetProcesses(string machineName)
# GetProcessesByName Method     static System.Diagnostics.Process[] GetProcessesByName(string processName), static System.Diagnostics.Process[] GetProcessesByName(string processName, string machineName) 
# LeaveDebugMode     Method     static void LeaveDebugMode()
# new                Method     System.Diagnostics.Process new()
# ReferenceEquals    Method     static bool ReferenceEquals(System.Object objA, System.Object objB)
# Start              Method     static System.Diagnostics.Process Start(string fileName), static System.Diagnostics.Process Start(string fileName, string arguments), static System.Diagnostics.Process S… 

#Here these all are static method you can see 'Get-Processes' this make object for every process in our system 

[System.Diagnostics.Process]::GetProcesses()
Get-Process

#Both Produce Same Result. Both are same thing but called by different way
#Get-process is cmdlet

# But PowerShell adds extra features:
# Formatting
# Aliases
# Pipeline support
# Additional properties (like CPU, WS, etc. calculated)
# Error handling
# Remote computer support

# Handles  NPM(K)    PM(K)      WS(K)     CPU(s)     Id  SI ProcessName
# -------  ------    -----      -----     ------     --  -- -----------
#     220      12     4244       7884              1504   0 AggregatorHost
#     168      11     2800       2700              2184   0 amdfendrsr
#     418      24    14088      46116       0.67  12220   6 AppActions
#     410      25    16588      47244       0.22   8844   6 ApplicationFrameHost
#     368      19     5012       8196              4696   0 AsusAppService
#     285      13     3132       5900              4208   0 AsusOptimization
#     135      10     1744       6552       0.09    472   6 AsusOptimizationStartupTask
#     450      19     5164      11632             18096   0 AsusScreenXpertHostService
#     276      14     3272      14204              1708   6 AsusScreenXpertUI
#     480      15     3712       6736              4796   0 AsusSoftwareManager
#     573      30    39984      43112       0.77  12872   6 AsusSoftwareManagerAgent
#     193      11     2160       2660              4724   0 AsusSwitch
#     447      20     5532      10800              4740   0 AsusSystemAnalysis
#     224      12     2640       3288              4732   0 AsusSystemDiagnosis
#     358      18     4636      15276             10848   6 atieclxx
#     226      11     2456       2852              2108   0 atiesrxx
#    1337      14    12916      23532     666.59  14448   0 audiodg
#     182      10     9268      12844      14.94   6332   6 bash
#     122       8     1612       7040       0.02  11040   6 bash
#     311      25     7424      19500       0.08   2040   6 browserhost
#     299      25     8196      20020       0.09   6148   6 browserhost
#     192      14    10836      21740       0.33    764   6 chrome
#     351      23    39860      92000       0.48   4000   6 chrome
#    1537      66   238792     239724     107.89   4708   6 chrome
#     258      18     9896      23500       5.72   7316   6 chrome
#     268      23    24208      64464       0.22   7320   6 chrome
#     255      23    30072      72000       0.28   8160   6 chrome
#    2440      95   143276     301016      55.53   8640   6 chrome
#     531      28    16868      42088       0.16  11008   6 chrome
#     257      22    19872      51760       0.19  12596   6 chrome
#     260      22    20656      55776       0.19  13556   6 chrome
#     187      18    14924      29812       0.05  14444   6 chrome
#     331      28    30816      70792       0.27  14864   6 chrome
#     272      23    26268      71204       0.27  16716   6 chrome
#     535      44    31552      65516      27.67  16776   6 chrome
#     291      25    39940      99888       1.23  16828   6 chrome
#     256      11     2564       9336       0.02  17028   6 chrome
#     407      39   357556     442540     274.61  17276   6 chrome
#     447      46   285252     352244     387.31  17608   6 chrome
#     257      26    72148      99136       1.20  18484   6 chrome
#     261      26    71264     101500       1.41  19748   6 chrome
#     365      35   202616     275192      28.58  20900   6 chrome
#      57       5     1932       4880       0.03  18308   6 cmd
#      57       5     1920       4520       0.00  20996   6 cmd
#     370      35   130144     153048      10.11   7196   6 Code
#     368      21    14752      43396       2.69   8636   6 Code
#     367      35    99972     115228       3.14  14160   6 Code
#     508      53   295808     333680     113.47  15916   6 Code
#     694      31   191640     149064      35.92  17724   6 Code
#     334      30    84884     103916       4.44  18164   6 Code
#    1255      71   117856     171156      43.20  18740   6 Code
#     220      12    10760      26184       0.02  19088   6 Code
#     345      29    82296     100056       2.80  20772   6 Code
#     182      12     7380      13088       0.13  11524   6 CodeSetup-stable-e7fb5e96c0730b9deb70b33781f98e2f35975036
#     355      25    28080      49268      18.64   1596   6 CodeSetup-stable-e7fb5e96c0730b9deb70b33781f98e2f35975036.tmp
#      97       8     1176       7420       0.02   1728   6 conhost
#     133      10     1604       2064              6084   0 conhost
#     120      11     1600      10024       0.02   9800   6 conhost
#     111      10     1484       8372       0.42  16920   6 conhost
#     120      11     1612       9496       0.02  19708   6 conhost
#     139       9     1424       9812       0.02  21364   6 conhost
#     499      29    16872      40552       0.45   7376   6 CrossDeviceResume
#     801      76    27832      82804       2.53   7436   6 CrossDeviceService
#     784      29     2776       3452              1208   0 csrss
#     745      33     3476       6112             11508   6 csrss
#     535      21     8604      29428      13.75  12208   6 ctfmon
#     180      10     2076      13096       0.03  19416   6 dllhost
#     133       9     1424       6540       0.02  20484   6 dllhost
#     260      13    10224       7524              4816   0 DtsApo4Service
#    1536      70   123160     112456              1808   6 dwm
#    3950     118   160668     330000     133.97  21100   6 explorer
#     464      22    12116      34492       1.95  16620   6 FileCoAuth
#     453      18     7112      14592              7148   0 FileSyncHelper
#      43       8     2032       1040              1684   0 fontdrvhost
#      43      10     4220       8120             18292   6 fontdrvhost
#     300      14     3208       3504              4840   0 GlideXService
#     272      13     3144       8608              4804   0 GlideXServiceExt
#       0       0       60          8                 0   0 Idle
#     582      29    17308      43172       0.36   5024   6 LockApp
#    1827      29    11340      22576              1516   0 lsass
#     177      10     4488      10076       0.03  19628   6 m365copilot_autostarter
#       0       0      968     150852              3660   0 Memory Compression
#     493      18    13492      16724              4952   0 MpDefenderCoreService
#     186      12    11676         20       0.13   1764   6 msedgewebview2
#     463      31   125072        508       4.36   1964   6 msedgewebview2
#     391      23    16120      34724       1.64   2840   6 msedgewebview2
#     185      12    10936      17292       0.20   5312   6 msedgewebview2
#     374      22    15152       6972       1.08   8276   6 msedgewebview2
#     150      10     2568       6264       0.02   9068   6 msedgewebview2
#     669      33   181604      36268       1.17  11080   6 msedgewebview2
#    1368      55    48420      11784       2.05  11368   6 msedgewebview2
#     151      10     2540       8068       0.03  14720   6 msedgewebview2
#     394      33    67264     104048       0.88  17160   6 msedgewebview2
#     634      28    66980      64216       0.44  18052   6 msedgewebview2
#    1199      54    44328     110088       2.44  19588   6 msedgewebview2
#    1044     256   344996     282320              5032   0 MsMpEng
#     145      13    34092       2676              4992   0 mysqld
#     505     301   594276       7840              5932   0 mysqld
#     211      12     4460       5908              8232   0 NisSrv
#     815      28    33432      28612              4892   0 OfficeClickToRun
#    1217      72   104292     159856      29.77  15036   6 OneDrive
#     716      43    87276      39792      41.44  18344   6 OneDrive.Sync.Service
#     208      12     2664      14684       0.50  16564   6 OpenConsole
#     159      10     2360      10936       7.27  20664   6 OpenConsole
#     956      92    48768     154840       1.22   6180   6 PhoneExperienceHost
#     701      52    82872     112292       5.11  14600   6 powershell
#     692      65    37380      97452       1.78  19292   6 pwsh
#       0      20    11448      27340               272   0 Registry
#     556      17     8180       7936              4856   0 RtkAudUService64
#     458      15     6828       6268              5600   0 RtkAudUService64
#     453      16     4344       7088       1.05  12252   6 RtkAudUService64
#     137       9     1928       2960              4884   0 RtkBtManServ
#     595      25     7544      34024       0.64   9528   6 RuntimeBroker
#     164      10     2380       9776       0.16  14688   6 RuntimeBroker
#     266      14     3476      22996       0.11  19424   6 RuntimeBroker
#     571      25    10416      32764       0.75  21228   6 RuntimeBroker
#     650      25    28308      32704       6.31   5256   6 SDXHelper
#     884      45    47328      93516       1.94   3980   6 SearchHost
#     673      18    11440      18260              5388   0 SearchIndexer
#     529      23     9104      25336              9564   0 SecurityHealthService
#     181      11     1924      10708       0.02  18888   6 SecurityHealthSystray
#     723      56    31420      32596              4876   0 servicehost
#     794      13     6320       8660              1496   0 services
#     706      34    21320      74340       0.95  20096   6 ShellExperienceHost
#     437      24    14768      52500       0.11  11612   6 ShellHost
#     789      24     8216      40300       2.80   1700   6 sihost
#      58       4     1292        768               804   0 smss
#     622      35    34304      91408       0.33   3436   6 SnippingTool
#     555      26     8656       8200              4328   0 spoolsv
#    1136      54    75576     113164       2.88  21412   6 StartMenuExperienceHost
#     241      23     2556       5168               912   0 svchost
#     159      31     6412       7208               992   0 svchost
#     341      29     4044      11536              1040   0 svchost
#     288      24     4220      10268              1212   0 svchost
#     134       9     1748       9092              1536   0 svchost
#     185       8     1812       3300              1588   0 svchost
#    1408      33    16512      30900              1652   0 svchost
#    1488      21    13892      18632              1792   0 svchost
#     415      14     3988       7840              1840   0 svchost
#     347      11    27256      27208              1908   0 svchost
#     205      12     2356       9424              2032   0 svchost
#     258      14     3460       6520              2072   0 svchost
#     349      10     2572       6468              2080   0 svchost
#     132       8     1720       3100              2152   0 svchost
#     542      20     3996       7056              2168   0 svchost
#     255      13     3108       5676              2284   0 svchost
#     337      13     3188       4960              2292   0 svchost
#     519      18    10564      30912       0.89   2396   6 svchost
#    1148      23     8056      16596              2420   0 svchost
#     463      14    17216      17484              2432   0 svchost
#     154      42     1840       2508              2484   0 svchost
#     206      11     2608       6392              2496   0 svchost
#     609      19     9732      36856       0.98   2604   6 svchost
#     225      13     2788       5608              2692   0 svchost
#     179      11     2168       4448              2704   0 svchost
#     182      10     2276       4488              2712   0 svchost
#     308      13     4136      16300              2752   0 svchost
#     507      15     3416       6996              2924   0 svchost
#     190      11     2220       4500              3036   0 svchost
#     128       8     1812       3312              3200   0 svchost
#     151      10     1964       4092              3264   0 svchost
#     205      11     2128       4044              3280   0 svchost
#     363      19     6984      11584              3416   0 svchost
#     264       8     1524       2416              3532   0 svchost
#     247      14     3504      19204              3540   0 svchost
#     179      10     2172       5748              3548   0 svchost
#     263      15     3712       7544              3628   0 svchost
#     188      14     2232       6548              3720   0 svchost
#     323      13     3012       5940              3784   0 svchost
#     185      13     2072       6876              3792   0 svchost
#     514      16     4704      12628              3940   0 svchost
#     204      10     2040       4580              3972   0 svchost
#     168      10     2056       3800              4116   0 svchost
#     560      29     6988      14680              4172   0 svchost
#     278      16     4028       8492              4216   0 svchost
#     493      35    15156      18724              4356   0 svchost
#     183      11     2052       3796              4464   0 svchost
#     347      31     5308      11364              4552   0 svchost
#     425      19    25240      35556              4764   0 svchost
#     812      28    35672      52384              4776   0 svchost
#     280      15     2972       3760              4824   0 svchost
#     392      22     3256       6108              4864   0 svchost
#     411      17     8556      14336              4908   0 svchost
#     133       8     1392       2072              4920   0 svchost
#     498      23     5808      13524              4944   0 svchost
#     480      24     3784       6088              5140   0 svchost
#     212      13     2492       5112              5156   0 svchost
#     154      10     2084       8172       0.06   7304   6 svchost
#     160      11     2084       5132              7480   0 svchost
#     495      20    10352      24988              7936   0 svchost
#     498      19     6932      17900              7992   0 svchost
#     135       9     2028       2660              8104   0 svchost
#     267      12     2876       6140              8660   0 svchost
#     280      14     5556      15836              8760   0 svchost
#     210      12     2576       6136              8868   0 svchost
#     269      15     3124      10732              8940   0 svchost
#     203      11     2428       5940              8956   0 svchost
#     246      14     3492       9160              8992   0 svchost
#     513      26     6908      17116              9664   0 svchost
#     485      20     5860      26012              9676   0 svchost
#     119       8     1356       1976              9792   0 svchost
#     135       9     1748       7476              9904   0 svchost
#     481      21     9948      28760             10484   0 svchost
#     709      21    11672      18504             10496   0 svchost
#     177       9     1972      10004             11164   0 svchost
#     132      13     1768       2712             12528   0 svchost
#     106       7     1288       5876       0.02  12564   6 svchost
#     292      14     3616      17568       0.20  12744   6 svchost
#     350      23    42128      41924             13612   0 svchost
#     463      20     5600      36084             14204   0 svchost
#     238      20     2356       5052             14884   0 svchost
#     194      10     2728       6264             16008   0 svchost
#     272      15     3872      18356       0.19  16580   6 svchost
#     498      22    10712      39012       0.86  18976   6 svchost
#     170      10     2560      12752       0.28  21016   6 svchost
#     409      24     5500      24084       0.28  21272   6 svchost
#    5209       0       44        124                 4   0 System
#    1525      75   143656       3840       2.88  20568   6 SystemSettings
#     274      33     6944      16980       0.42   7404   6 taskhostw
#    1400      87    87952     127656       9.63   9992   6 TextInputHost
#     520      42    33224      47460       7.45  10196   6 uihost
#     137      10     1884       3980             15936   0 unsecapp
#     136      10     1988      10232       0.06  20964   6 UserOOBEBroker
#     165      14     2800       3364              4932   0 vmnat
#     100      10     7888       2080              4928   0 vmnetdhcp
#     227      17     4108       3376              5396   0 vmware-authd
#     206      19     4032      10264       0.05   9432   6 vmware-tray
#     230      14     3432       5416              5404   0 vmware-usbarbitrator64
#     911      38    13640      72024       2.45   9468   6 Widgets
#     347      20     5528      20096       0.78   3592   6 WidgetService
#     685      36    41572     101340      15.63  11532   6 WindowsTerminal
#     175      12     1824       3368              1352   0 wininit
#     294    1293     2880      17776             10388   6 winlogon
#     182      14     2292       5744              6344   0 WmiApSrv
#     396      23    20832      19176              6800   0 WmiPrvSE
#     234      11     1884      12372       0.06  17668   6 wsl
#     245      12     2500      13340       0.05  18028   6 wsl


#One more static method class Math method name round type static
[Math]::round(3.123,2)

#[DateTime]

#Here clasname is not DateTime it is alias for System.DateTime these thigns are called type accelators