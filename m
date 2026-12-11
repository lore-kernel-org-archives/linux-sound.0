Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796989182;
	b=s2REspZuZwYrnUjV+iJ1FVIkeJ6pYFiG/bybXTK4UiNET/H9Ryx4xxeZHLCrpj2x0avo
	 dEuOqBrGaJKaSsJfVgiT66jMRzjRBnp7nN9xirs3uDdFKFtpN28uG2zHcROtS6Tbvgx/g
	 9rSZ+hWauIGoqpYPrJe03xoWJ1oIcWyz2+5qwdce5DwqgMEiIyZ1vUY4RU5edVT0UhnAU
	 fwTcYrAk3nXYZvqieGyDoNMSJr49lh/O8OceIWUlQotDxYmCLFP+m2BPgvyhu4mKOLMJ0
	 zEiZM4nQU4rwzRXsOYQ6FOS3nKb6EvGVMquU0BY4oV2T0UMX9oHy6L8psGrQUG/mPvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:Content-Type:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Reason;
	bh=ry1FAnxVaQtrZT9hV8hxXFllyMWptiCI0ZYJ88fCeWQ=;
	b=Y8WL//kQkyKe0iSwzj0s2/ikrf5B0oo41z0DY7Zw2ZIBONsGNCArQ7fxAq1+i1HMKjOs
	 41wvJI3tPvpW1ikploP5GS4fYQhYydeKoY1aKE2VIcJW8NEJlrEAz1HJ5S0Pn7lSSqfPQ
	 kh2Rmsy7A64bFv0ib4YlhoT6T6ppK+5wAOZCIHcX71ApXJq+GadaC8VPQ8I+zET7P3lRC
	 hhosroygE1C2Me12KFblTFmbHY+hCMEFsrz7DxL7S+Iqza9vPoQkjjPUtFqDGnUxtSKbY
	 uh7usyu9Nd8MgDHG4wKBn9pCuE7wJ9gy3QmO9u2LNn4o6cveLC4kDFeivuwIX3e2ptQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=AAAIN40y;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=VFc011C4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF0F2606A31A;
	Fri, 11 Dec 2026 11:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF0F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=AAAIN40y;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=VFc011C4
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBBdUop1698514;
	Fri, 11 Dec 2026 05:39:35 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=ry1FAnxVaQtrZT9h
	V8hxXFllyMWptiCI0ZYJ88fCeWQ=; b=AAAIN40y11nKZ46BlT0EBE9w3fvhe6bS
	x0IkS/mebxxDrjYZVwlJBxMXTbPdy2Cf9qT2QnNMa6WdEQUohDW01YHHE/yy/dUr
	TqTpdsYdcuiZIkcEVymVjrHT1lFuicJbCmqdkwPQdCB/6PS23egucr1ZTxQtE6hL
	vjqFi3s9oFBoR01SiNLJGc4hCFsLlIoI/gfhXsCdsHic3f7oG4G9AiFhI+vj5LgF
	CfrQtp3/ZW/xYJKZjPftLAvcAHX9EQLJ3AlHuLh7OuvWuJQku0pINmlRxF/qcDVm
	xoI99BXtuWh+V3o3H48Ba51R2gn3vdeT2ppgczy6tyTWvIzqPlyAqQ==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11023133.outbound.protection.outlook.com [40.107.201.133])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jf9u73fv2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 05:39:35 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fXlsgT2lKA7SNbb38lVa7YPNWdgj25aIlonlSHN15Qf2woDt99CyitgrXKYWtepIaXsqUP2D6+yhDr2+A4lICyek7hQgfXWkgRey3bKVFjMom23WQEnSsKMW79tx06CJVcabz8cMT3xePInp7RrzTR2MJX1uI6og9N2UNln7bCabAaodJzR7YPt3vVrThl1860HoXeBbpRdqi4dGs2/ATIn5+DToTZxrXIRAbkMHdkYoLv6jbsrNX+ZRUvaK81P/gsQ4zjYSr09D+KwZaRZkfdsAXKFaRpa3L9ykdqI7nl646TcNm949dbkC3Uy0LJmd2S9jd1vYreMgjdwWZz86HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ry1FAnxVaQtrZT9hV8hxXFllyMWptiCI0ZYJ88fCeWQ=;
 b=Lg85aT3jfjoZ8pIJoCicGdtAT33N5LFPFhDNbxbuiS80csLCPI/EKxGdNEV7+0qhDAyZogItFyPWZzg1rPqICJp/yAnbGcO3FmrKFpqUTD7bjuPNRXbwH4a5ROfESRpO1mclb1ITefSInaYzCiRNeDjl07sptO4Gv5azyiiUw3qG1Z0+sB03L6/F6nqQ8iQnElIW/tRD3HAsW3R7FF/NlmcU5/FtTdHD0RX48xgR4Ds9LuVqZuN3okqOnJK9FlWj6xeML0LJu3BwnFgaRwbAUXOjI2X8Qk6Vd4mby0vZMB5HA5WEw2l1i3906GEJlA15/PY3kRb943Y1L4y7TQAflw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ry1FAnxVaQtrZT9hV8hxXFllyMWptiCI0ZYJ88fCeWQ=;
 b=VFc011C44BXN5c9cjVhr6Bc09Yg7oq6ybwCurqJmm+aqozz8RITUEnSejkwsulg6mVKcoM+ihZ9jmHhYmu5OXlTwfoWHPOC31aX4suM4q6O5qBmgqsP0OBiwcG0h8R1LQuILh8JucOHEKT3lIr2kHpJzgi9s3AxaORnfF20/dfM=
Received: from BN0PR04CA0098.namprd04.prod.outlook.com (2603:10b6:408:ec::13)
 by IA4PR19MB9042.namprd19.prod.outlook.com (2603:10b6:208:54d::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 11:39:32 +0000
Received: from BN7PEPF000000A8.namprd05.prod.outlook.com
 (2603:10b6:408:ec:cafe::17) by BN0PR04CA0098.outlook.office365.com
 (2603:10b6:408:ec::13) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Fri, 11
 Dec 2026 11:39:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN7PEPF000000A8.mail.protection.outlook.com (10.167.245.232) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 11:39:31 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 9A172406554;
	Fri, 11 Dec 2026 11:39:30 +0000 (UTC)
Received: from ediswws07.ad.cirrus.com (ediswws07.ad.cirrus.com [198.90.208.11])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 7C69F820273;
	Fri, 11 Dec 2026 11:39:30 +0000 (UTC)
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: broonie@kernel.org
Cc: lgirdwood@gmail.com, yung-chuan.liao@linux.intel.com,
        pierre-louis.bossart@linux.dev, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org, patches@opensource.cirrus.com
Subject: [PATCH] ASoC: sdw_utils: Add support for Line In/Out jacks on cs42l45
Date: Fri, 11 Dec 2026 11:39:25 +0000
Message-ID: <20261211113925.1155794-1-ckeepax@opensource.cirrus.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN7PEPF000000A8:EE_|IA4PR19MB9042:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: b3847d13-aed1-4f2d-c07d-08df577b6c70
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|376014|36860700016|23010399003|82310400026|16102099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|261022105027099003|261021135927099003|10067099003|261021123027099003|261021121427099003|11063799006|18002099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	4p/7OLyzvYQ3ZrPTHibAVCH3ykEzoBSFPiW/e8uopcvWN0eXeQQqeb79gcpvRke8lSt1IzlPDw4g8i4wBPBCb7UdVPP1T27RMJz894kCcU3sxap31KU0hHUgJGBhnFciYlw5AXmxsZ7BxBifc9cFd5D9G8LqgFM+ndMuThgZnhsmf9dh2SfTVkTqFhI6RvWfVMqm2y4sa4r+wOod8rSb9utFNY0nJhQaVD2diGxjdcvKRc6Gv0JLHOXWHjv+giVMzLhbHuw/DJxBa5k9J4QBmdkMmSbC0oUdimFCtTdAByjB5I+fwnEiLf34lQyf4plLQI0rvzePDTK1oA0PvWW191IOYiYsuM+n9CLg6C02iQFDEIZjy7v5bylHgEWu0Q/KUTuLM+BTtA4vfLjfufkps2bXjG7ZV9vDJVDpHJY70FOkqd30IFfLE4lLA0eiJHmuZ88jeE23jOzMkl7dIkLy8mkv6oyIE6lBsACG1rF3ZMDVmifKG/TvgPxR+1AYm11wJdtztlEljWHtUkYJztpS/8QFv57ztpV/YQ4Pz7GpP1hROTD/uZYzK0J0b6V3whB+4G4auYbCrURRkWefnvtX9WyLkX7XnIxq1J+FWvMJbOz79ZCm97lYL9jlDilhVziXY5g6+FAMqcxhVimNu4zwNr05e6/bGZYHKmLMvHyzSXfGq7FKglG+6wgFsNHo4jfLT43Qts7VsHkmq8KI09V/Yg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(61400799027)(376014)(36860700016)(23010399003)(82310400026)(16102099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261021135927099003)(10067099003)(261021123027099003)(261021121427099003)(11063799006)(18002099003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	OlFRkeTNwiW2UEaYN54zF7O6ZsC4H1gu83m5AbkaoCsRfwo6Aln4Xh4gKQ/ivtnrXDYxWoGii2n4Yb8poqytot13KUpE7W4pt8HHPt0/UPEwntloMWe2WBQGkltiOoGWemy/VsBayYRZUy+jOWPOEhUYW/GwAebjo3AnYHh1Ld+ml9OxL1n8cJzMrY97fmswcVQ6JJ4/1vwDMqzekYggbom0FP7vceCdPkb1O1U67JY89QHHvxrq6wK5gJQqID2xoT5kCXxVQFa3luyounNxCtLHpJVfcNqeOqTu9w55xftErCvJVfdoklCZIS6tBRV8clhGTlsqF+4fljdFZTG1yNYZ7y5uriT0cdjj+SoAZnOSfZayK3u3cOU6Kv5ObDmqxZuYDRJGSEo2Rce79l2uOPx8nhqvtlXDiXTuIJrOiO3h+YVqjJrE+sluNwItYBF6
X-Exchange-RoutingPolicyChecked:
	YVN9bcM5ENWb8SZyXAmtoQifZGRex0knmpu6jzC/wwR0hIoTFQKs410+xLz4i7wHRIgLFGKOCS38kVlVQioWgrXjcitCDlKYMJxNVvntMpba3hB8Juz5Ptphy/3CYx7SBypLpnbYTUP6/hq5WcgM/Jnvp8ruXV/CC2+wTJkeSEYPAWmKJagQu+cyDWbBAU+EnzWnZsZ2RnP+kETtwswg3I3EHuvJ2eObJIeY7yXPJrz/cdqdyQcfA15hjEg8SygokhTc4gfr4OxLGi8sN9uJ0Lw+XyxM1ehRD4N+w5Tq5STlk9Msq5koqR1h/SFz/m20fMRjISKt3sXbZRpxvKK8oA==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 11:39:31.9688
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b3847d13-aed1-4f2d-c07d-08df577b6c70
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN7PEPF000000A8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR19MB9042
X-Proofpoint-GUID: ZsEv1sGI_gXrVLgK5NlTRG57RspXprH2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NiBTYWx0ZWRfX6oOMEVwHBmKq
 TmCfWUXmgF6DjGWZOpYudYp8LE15PTF/abuSXtr0i9HqutCfIakjz9IwcD34oOlFtAxJSdTwwe7
 Rp8crXDcYNptt2Jzb03hJQD2MRP6YzE=
X-Authority-Analysis: v=2.4 cv=Q89HcI2a c=1 sm=1 tr=0 ts=6b1be0f7 cx=c_pps
 a=4JgRTaXVPfESfdVeiImlhw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=n5I_FW5FJ6kUu91phGgA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NiBTYWx0ZWRfX7MjupdePTy8A
 3W+Mxb7nb7SyhDAcrIVLDxNQS7tndVs4f1baxUP02lVKAY5Dv7hEYvkVe+TrRZsQFjWxT+gtwUR
 r8A5FCpSA8E9lYrI8iQLbPJQgYkMlPQ1HYyn3mPaSIwNKPt0Aa9LA9r8ARv8SccMIFmwxfLF6dP
 lK9B4vNJf1LxOOEhi3RR/Ra4aKi5GA6Iks/uwREJl2ru55qnEsDrVrqB2tTB+A0AXWoJdl37sOu
 PsvvBjNEBaz4c3tU3bWpDjU0My1ha4coTtAXbaxKWMIHkx/4U/LL//WRxw0pWu8Vca+5TdWO3j+
 j08vRX2IpNj/1PsveS8rnRK3UO7zzOLwzHjV+jtD5SDO3dU4T4xu/lWPg0ElMzjBHdVT3ozRt6v
 P8Z8cDyhsow+BeFGtmVRBXR9dKsJgnbAnZBJQ1bXZNIvdyH2sJ+vK7tOPmwdx/C+/WAzeVNZE9z
 Qqds9EQ/PMEyhXoJtzQ==
X-Proofpoint-ORIG-GUID: ZsEv1sGI_gXrVLgK5NlTRG57RspXprH2
X-Proofpoint-Spam-Reason: safe

Add the currently missing Line In/Out support into the jack detection on
cs42l45.

Signed-off-by: Charles Keepax <ckeepax@opensource.cirrus.com>
---
 sound/soc/sdw_utils/soc_sdw_cs42l45.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/sound/soc/sdw_utils/soc_sdw_cs42l45.c b/sound/soc/sdw_utils/soc_sdw_cs42l45.c
index 647923d9669fd..1e656f42a9c59 100644
--- a/sound/soc/sdw_utils/soc_sdw_cs42l45.c
+++ b/sound/soc/sdw_utils/soc_sdw_cs42l45.c
@@ -21,6 +21,10 @@ static struct snd_soc_jack_pin soc_jack_pins[] = {
 		.pin    = "cs42l45 OT 43 Headphone",
 		.mask   = SND_JACK_HEADPHONE,
 	},
+	{
+		.pin    = "cs42l45 OT 44 LineOut Stereo",
+		.mask   = SND_JACK_LINEOUT,
+	},
 	{
 		.pin    = "cs42l45 OT 45 Headset",
 		.mask   = SND_JACK_HEADPHONE,
@@ -29,6 +33,10 @@ static struct snd_soc_jack_pin soc_jack_pins[] = {
 		.pin    = "cs42l45 IT 31 Microphone",
 		.mask   = SND_JACK_MICROPHONE,
 	},
+	{
+		.pin    = "cs42l45 IT 32 LineIn Stereo",
+		.mask   = SND_JACK_LINEIN,
+	},
 	{
 		.pin    = "cs42l45 IT 33 Headset",
 		.mask   = SND_JACK_MICROPHONE,
@@ -49,7 +57,8 @@ int asoc_sdw_cs42l45_hs_rtd_init(struct snd_soc_pcm_runtime *rtd, struct snd_soc
 		return -ENOMEM;
 
 	ret = snd_soc_card_jack_new_pins(card, "Jack", SND_JACK_MECHANICAL |
-					 SND_JACK_HEADSET | SND_JACK_LINEOUT, jack,
+					 SND_JACK_HEADSET | SND_JACK_LINEOUT |
+					 SND_JACK_LINEIN, jack,
 					 soc_jack_pins, ARRAY_SIZE(soc_jack_pins));
 	if (ret) {
 		dev_err(card->dev, "Failed to create jack: %d\n", ret);
-- 
2.47.3

