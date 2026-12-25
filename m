Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798213271;
	b=Sv9Uvp9KJwvvgdqqilcZYIiyEa5W8YkxYjXngzhrh1svXnjaYIis52j8GB69W0TXe3Yi
	 kYNHz+NWWGvmxm24jeFAxNzZ/OXwRaWvagRpRxVstt4+lttqFAW2Wh2xbpc2TB3tjfyLI
	 B0mzQ59X0NnW6uWx+LALKDC+YHoQ6jhqiTkzzF23XWWDoPkXB7qBantF0Po3laNwkUVJN
	 KQUUD7YWgp9Mghy6YyvvoOLEcvuF2pHRyWbgGjylcsoVcEGrIMJBVPLB5gOQaGGlWhRmp
	 agOSM7sgL27vb86kIhVfYYguWyQWO+n8ERPj6GPWKOJxkaQgSB1iXp3rQBi2PPXJlxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798213271;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VwrjQ19twY+vsIk8h4N1hm7bqS8ecB3FDzNgLwwGzUE=;
	b=yhRoDWgBlBCbBhRh/S01Ce3cFtGHl0mcG5b7a/sHIMYOaiqRjw37SMdtM641yKDSEKDh
	 dDohon10T5AlX6E3bpAq4XKGj4xOmVqdmF/HHe1VTZqSC96IBtou9J99VVY8m0Oy0eG4/
	 YkV25bxTshZQfMZOv69a9m/9JWTGpOm2dv39D0/chQ3xDg9H/bsohGibCB/GDlgdMvJxx
	 0xkbzC2II8yPrl8IDB5Q/lkDjQGLAAFOBVWlqS3Of3tUMuE6Fb7IXXhzrNVcFgoj413+9
	 c4q8D6O0NYBrvszsLJ6XLFS04iuNQfBgYHLBhuId1/SGQRat46a4MHmbxaRXxI8DQEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=d6KbK0Sm;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=B0SFNmG9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A27606A31A;
	Fri, 25 Dec 2026 15:41:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1A27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=d6KbK0Sm;
	dkim=pass (1024-bit key, unprotected) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=B0SFNmG9
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BPCAIcE1086265;
	Fri, 25 Dec 2026 09:40:39 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=proofpoint-05-2026; bh=VwrjQ19twY+vs
	Ik8h4N1hm7bqS8ecB3FDzNgLwwGzUE=; b=d6KbK0SmTeF0ULD8o+pLaYtppLd0D
	vAR0YZ2dd2TzLdnunNhBrvqr391GD8B7M5oE4y5sOtG5NO+4xMRHjLXRAGInZc7k
	aEFGkQ2iGKYzRjZT/hbwoD72KGcXGq6ARfbt68Nj0W3MOg/z+cec+tU3r417PTPg
	oBJO2Dp/oF8U24S65mXO/4f5g7V/Z2LjACJUXfp3l3HVUEMI4hDelzFRH2xc2vG9
	bdJTSiJez/WHubr9nQoHwD0pruzmH3actM7BdKT72qM5gbOuYfuTb1BySv/fb/XG
	mnR5izZjVUxa+hdhlZZs3AxDB3Bw3i8INP02UP+tz/PkoZ3IP3zDHhS0A==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010019.outbound.protection.outlook.com [52.101.201.19])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jrxsn6h3u-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 25 Dec 2026 09:40:38 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gf0hg40x02Qfs4aCbgOGnRGRGDVyeDQvptXwDVjh56y45q+uSApJ0nxGXX7iNK3Akh+N26WT+1MgE43a6j0zINkZeSCPInweCBBstCBGShHcQv/DLS72875CZ4V+P4DpwZhCi+cYjVTq3g8UGkeQ/LL1sQZt5GdAc6DnBOWpUgczIZkc3eX7XvsP0HUGZIpjo0oTfOueohSbvL5IEQ/kOdY0m/TMd1TSPWYTFxxUL/ZOvVe+0NbkZfVpc3rVqi6zspgNvo+eIae5KKnfRMEzwLlLQZu5Y9PZQdk5/rf9hg8SLwqrXZoMKmmCCKIkamsKtodlhG3DIBWukha/5XS/1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VwrjQ19twY+vsIk8h4N1hm7bqS8ecB3FDzNgLwwGzUE=;
 b=QDIk60U2UCUnFL0N5nJwI8IOO+2V70Tw31i+ZmM3Lk4WYEQ3GrvrP5fHD68YmtZRyZQVJvJoY+JaujIv6sl0xrRd9W3O+M3lf6ZPVRr61M6o/OC2ry5lbnBe4d9IqS9Aj0rFIi7JNieCRmp+a2BqKQxRJw2XGpX3zLvV1urR1gGB2T4iCT8dWhPsSHiA4kAsSC0qEi0gYd0FFNnEceMAKxCMx/59tGiqgHtKmXlJnQFbiU36QhTAlFSQEievvCyOnLHaMtuANTeGJR1ap4u6sM62qk8eAIlRStPct1N2I9BNNxaFwrQLZYljNl9KCNDCnHJSO/Gb5R+L2eM+wHGRkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=valvesoftware.com smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VwrjQ19twY+vsIk8h4N1hm7bqS8ecB3FDzNgLwwGzUE=;
 b=B0SFNmG9/3Ir3VnhrsROTb0iP/9hq6G8RWNziVUgTvkNcN9yVdA3i3AXgySBCGXmAthpvMijGbZ1MyNJsmItGYLc13BTt3XRkFjBoD1dyVUETk0QSnwhU9MgztTbeb0y1hiXimfVMmDYpFMfSD9C5eJP6pWhcqo3mPfg0VZaPtQ=
Received: from CY5PR20CA0006.namprd20.prod.outlook.com (2603:10b6:930:3::30)
 by MW4PR10MB5838.namprd10.prod.outlook.com (2603:10b6:303:18e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Fri, 25 Dec
 2026 15:40:36 +0000
Received: from PH2PEPF00048917.namprd05.prod.outlook.com
 (2603:10b6:930:3:cafe::88) by CY5PR20CA0006.outlook.office365.com
 (2603:10b6:930:3::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.13 via Frontend Transport; Fri,
 25 Dec 2026 15:40:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 PH2PEPF00048917.mail.protection.outlook.com (10.167.243.73) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.6 via Frontend Transport; Fri, 25 Dec 2026 15:40:36 +0000
Received: from DLEE208.ent.ti.com (157.170.170.97) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 25 Dec
 2026 09:40:17 -0600
Received: from DLEE213.ent.ti.com (157.170.170.116) by DLEE208.ent.ti.com
 (157.170.170.97) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Fri, 25 Dec
 2026 09:40:16 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DLEE213.ent.ti.com
 (157.170.170.116) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Fri, 25 Dec 2026 09:40:16 -0600
Received: from LTPW0EX92E.dhcp.ti.com ([10.249.129.114])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BPFeBJt855190;
	Fri, 25 Dec 2026 09:40:11 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <linux-sound@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <broonie@kernel.org>,
        <ckeepax@opensource.cirrus.com>, <lgirdwood@gmail.com>,
        <perex@perex.cz>, <tiwai@suse.com>, <cezary.rojewski@intel.com>,
        <peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
        <kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
        <baojun.xu@ti.com>, <shenghao-ding@ti.com>, <sandeepk@ti.com>,
        <v-hampiholi@ti.com>, Arun Raghavan <arunr@valvesoftware.com>,
        Niranjan H Y
	<niranjan.hy@ti.com>
Subject: [PATCH v1 1/3] ASoC: tac5xx2-sdw: report the jack state after attach and set_jack
Date: Fri, 25 Dec 2026 21:09:53 +0530
Message-ID: <20261225153955.1021-1-niranjan.hy@ti.com>
X-Mailer: git-send-email 2.33.0.windows.2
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
Content-Type: text/plain
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH2PEPF00048917:EE_|MW4PR10MB5838:EE_
X-MS-Office365-Filtering-Correlation-Id: fe18601b-4a5e-46da-b8d8-08df629d6b6c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|36860700016|1800799024|261223233116899003|82310400026|7416014|18002099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261102123227099003|261028144727099003|10063799003|261009221227099003|6133799003|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	l5E/R7VN+BryGNRR0XNEhYfVXDnEezBoB1Ughr7VHPJjuP11i7nXSDG5KOzXz1EE1WY/ICPUxCn/4qR9V/UpeNIO7gNP3ecpAbBRr5HH+SSt/osucaopftrLEBPoEyXtAS+ktTbqzWqZUe2X/mWBQFrtsRDaXJflzJ2ZxEqn5j+Rc99XmSQuWwhbk/BlHqy9XB7BYtxQI7Cdw0SjppVWcUNauXUJQXOl6NlOqrrpb3+0/s3cyROSo2b3EB6pwXFyfed95EaYaRgLC2GFs+UMbsyPjxTjzDIq5JswS3+yga8gK1gprNCUNDZm4pRbt2+HY6b47iqRgUloKifDpWl5Zl4vaoZVNA91DMKD+NL5WetZvFStlpC1q0Rll59Y8Wzcj5a3FY1oz9we2PSQs8FtgYI2KZ50tqim3XKkBmD6Th/ikweLEk77NeHhK/wPYdOHUu4/uo84AR752XuIT1wFZkktW63/siUElzZ1/DnPcg1rQRq9MLH1zqtY7neLZwZxwWiG57O99sPQVBa+E0AYzVs8AE3tFF/A1mHErBFJqLwrXDfYxmUu2dQXXryuX95MK9YGJKboSV1+UINidHESXWIN8EnlAJWl6iwsga6TOwRo8JWDgdkGzIW/sWPmnpzMPGndxSFsaH5LN4VXVa3rWg==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(376014)(36860700016)(1800799024)(261223233116899003)(82310400026)(7416014)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261102123227099003)(261028144727099003)(10063799003)(261009221227099003)(6133799003)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JpAvFT2ARZUmnyOo2ntrP5c9fnMiqC0/G5HYlz4yM9WjaLWNRWplHcQY9JagcTYBvS+9mAqHlTEzX4l9RbGAVtGXT0vZZ5xN7hoFHAfFZ38apz7W4Cy4jYz8oURzzOmZjrbxNY8bl8V6Ukt7zguPBrVkRu2ggEfSozL4KitILuyYgTkF35Y7pjSIpXXZSSxQWRf1+g4KxBpTOgbt7CVpvCDXVfmarlGNx4mX9bPMRaWKcuPChvw5w2V6Mtei7J+C91RzFIqhkQQz2jaNcusP7gi+7BegKZgb7OE2HaMB27Cs308MWhYUljZV+Gl8as/MMdYDcsrl34ejjcFFzuDURoy9I0SAbOzgAyJTqRmHFFw473SbEoAGEesRrJ91MEWvi99n6zmXfPqBCmsMzXYqBIxLeBsc81h+BQXeX0+9MvTvpbslaFIbQ1YbKmJH02hS
X-Exchange-RoutingPolicyChecked:
	J2xRjXwWCEq4zBYUYjYIgoVQLMoQ8cU70Zg9ta+umS+T2A5dGxTqBIyqe9Q/lq//V2Opeyi2mxCFtkFNxF1j9vAellXuWDnqZowUcB14SDjYZULHLCCkZetD8nQkoNY5GYeBSzQhGQOrWCM7F6U6gbn2iTdJd0qyYjUiPA7XuDFeT4R6YtmnnZImpBwwWpdTL3x2zwXE6luftvlugE6NqIPZT/KI6Q6jkgFWEWvSGl253gHIORdd0IhKupCkyYKoEMezs7Uj+6eBq9djRuEH22OVFuTL2WAEr/shuWvHl+7/kB3Eh8YBHZZATfs3R03UGhVHrnydTjZi96bXwofuUA==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 15:40:36.0526
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fe18601b-4a5e-46da-b8d8-08df629d6b6c
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH2PEPF00048917.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB5838
X-Authority-Analysis: v=2.4 cv=XaAcX455 c=1 sm=1 tr=0 ts=6b2e8e76 cx=c_pps
 a=NuF0lfjhaYRYFIRzorixyA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=qP0CY5VhAAAA:8
 a=cPsXaYoGlW-G7R0mCYMA:9 a=4CXU-9TpCRKkFEEtk5TC:22
X-Proofpoint-GUID: UdVoXCbwrfWvKH730LG6jGoMXYCG_4SN
X-Proofpoint-ORIG-GUID: UdVoXCbwrfWvKH730LG6jGoMXYCG_4SN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA2MiBTYWx0ZWRfX1P9sqiIyj836
 iWl2+jHbl0cJjpZa/GSEXECYaHiFCifdqG3xS8uXbR1EDLB8QseYPA20FtpKDN4XkituZFSYSo9
 FzkjfJEVqrBXHZAJ7W4SpdKbfI+ulyQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA2MiBTYWx0ZWRfX35HEZD7SJTZf
 T6NPX0R2TQ8seyBgh8nCKmT6DOYnVWv0qrzY803uYHnMDRkChSG++gCNuexhLQv2+QrhtwHNeYp
 yrQQECTFh3KoV/KCtqprx+xXbpLfwA0Ra5Fmeq7211d7G8DXXoQd6nE8ngJKbct9dcZlTlrHitT
 zBt+A7Plc2/sKS1OloFJF58ahH6kwiF7Ytr7nYztzj3NiQsKW8zPJQcTNMOAlwLcFraFgBC7jcq
 wZW4/zbZPO7D+MEAv6hwvAGZ5jevyb3BTk548gDBCQDbSa+AByI7mDD6mXZK2YVuaOmAlIpwY4F
 DOqQRtz1pXAUj2nV4YADmcCkyLWI1P677MQmes3L63K6ep6mb7gQovNCsSMiVEot38cIk42w09y
 1yhfWZzSrR2UYTjv0bQmOtq7/XBzdzLWy/JYDCg8RZpRVHX9YE6MwRH/oqwOwaVe6MZWOGmsxD+
 J6KSjnqF9P4OV1o14Bg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250062

From: Arun Raghavan <arunr@valvesoftware.com>

A jack interrupt that wakes a powered-off link is lost in the bus
reset and re-enumeration that follow, and no interrupt is raised for a
jack that was plugged in before the jack was registered. Resume already
read the jack type but did not clear stale button state.

Move the read-and-report into a helper and call it after every
(re-)attach, on resume and from set_jack(). Skip the report if the
detect read fails, and clear the button bits along with the jack type.

[Niranjan H Y: added debug log and additional check in tac5xx2_set_jack]
Signed-off-by: Arun Raghavan <arunr@valvesoftware.com>
Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
---
Depends-on: https://lore.kernel.org/linux-sound/20261224124434.881-1-niranjan.hy@ti.com/
---
 sound/soc/codecs/tac5xx2-sdw.c | 43 ++++++++++++++++++++++++++++++----
 1 file changed, 38 insertions(+), 5 deletions(-)

diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sdw.c
index e379b91f7..3a043d6d4 100644
--- a/sound/soc/codecs/tac5xx2-sdw.c
+++ b/sound/soc/codecs/tac5xx2-sdw.c
@@ -855,6 +855,34 @@ static int tac5xx2_sdca_headset_detect(struct tac5xx2_prv *tac_dev)
 	return 0;
 }
 
+/*
+ * Read the current jack state and report it. A jack interrupt that wakes a
+ * powered-off link is lost in the bus reset and re-enumeration that follow,
+ * and no interrupt is raised for a jack plugged in before the jack was set
+ * up, so the state is read back on attach, on resume and from set_jack().
+ */
+static void tac5xx2_jack_report_state(struct tac5xx2_prv *tac_dev)
+{
+	if (!tac_has_uaj_support(tac_dev))
+		return;
+
+	if (tac5xx2_sdca_headset_detect(tac_dev))
+		return;
+
+	dev_dbg(tac_dev->dev, "jack state read back, jack_type=0x%x (%s)\n",
+		tac_dev->jack_type,
+		tac_dev->jack_type == SND_JACK_HEADSET   ? "headset" :
+		tac_dev->jack_type == SND_JACK_HEADPHONE ? "headphone" :
+		tac_dev->jack_type == SND_JACK_MICROPHONE ? "microphone" :
+		tac_dev->jack_type == 0 ? "unplugged" : "unknown");
+
+	if (tac_dev->hs_jack)
+		snd_soc_jack_report(tac_dev->hs_jack, tac_dev->jack_type,
+				    SND_JACK_HEADSET | SND_JACK_BTN_0 |
+				    SND_JACK_BTN_1 | SND_JACK_BTN_2 |
+				    SND_JACK_BTN_3 | SND_JACK_BTN_4);
+}
+
 static int tac5xx2_jack_init(struct tac5xx2_prv *tac_dev)
 {
 	u32 jd_int_mask, hid_int_mask;
@@ -924,6 +952,8 @@ static int tac5xx2_set_jack(struct snd_soc_component *component,
 	ret = tac5xx2_jack_init(tac_dev);
 	if (ret)
 		dev_err(tac_dev->dev, "jack init failed, err=%d\n", ret);
+	else if (hs_jack)
+		tac5xx2_jack_report_state(tac_dev);
 
 	pm_runtime_mark_last_busy(component->dev);
 	pm_runtime_put_autosuspend(component->dev);
@@ -1350,12 +1380,12 @@ static s32 tac5xx2_sdca_dev_resume(struct device *dev)
 	if (ret < 0)
 		dev_warn(dev, "Failed to sync regcache: %d\n", ret);
 
-	/* Detect and set jack type for UAJ path before playback.
-	 * This is required as jack detection does not trigger interrupt
-	 * when device is in runtime_pm suspend with bus in clock stop mode.
+	/*
+	 * Detect and set the jack type for the UAJ path before playback, and
+	 * report it: jack changes while the device was suspended may not have
+	 * raised an interrupt.
 	 */
-	if (tac_has_uaj_support(tac_dev))
-		tac5xx2_sdca_headset_detect(tac_dev);
+	tac5xx2_jack_report_state(tac_dev);
 
 	return 0;
 }
@@ -1776,6 +1806,9 @@ static int tac_update_status(struct sdw_slave *slave,
 	tac_dev->hw_init = true;
 	if (first)
 		tac_dev->first_hw_init_done = true;
+
+	/* Interrupts from before a bus reset are gone, re-read the jack */
+	tac5xx2_jack_report_state(tac_dev);
 err_out:
 	pm_runtime_mark_last_busy(tac_dev->dev);
 	pm_runtime_put_autosuspend(tac_dev->dev);
-- 
2.34.1

