Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798116372;
	b=ZPVqp9orBxL/YzN0nThOMA3ePCVo7opxwzR8mPkdy0eCQsGmQULL+pJTtxQuYDmC7+yy
	 9Jzf/TUCftyfkeQz6jX1guiCWJR/Rc3HnzIwKhKnGpNzNXONk0Glwth0BPz2nUA7PQReF
	 xWbSfO35rs44sdjDTtAIGYv/OdTWllXpRxkwR27D9IwpbJBZoqgmQWfglPP1G6i7x1WW3
	 MJ87gMIypeQdaXsVConZWMM3jPrO23kvtuBsvs83iLwLA9aYuOWLyNG+YqUNsCHxcv73y
	 FqVza0OkMx8Wht+/A7UK3Ltl32LtGO8YHZL37hJ/+uZxrmzZu0rpxEKhltgkpaNHgtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BvLvOCvLQAbQqTeOs/lJW99LJWq4rG4BTOLS37K+dOA=;
	b=c60+Eu+yUrWb3s0Vrh338bAWAWeaQPWI5znrdSis2/jyEqEqcQxQ1IhvMlF1ErpqPbJ5
	 S3RmvZNSywaKHdhaHld0onyL+R8lTpZnxh+zbaRylt4Zb/7jgtlVgGHdiC85v5GznAs9b
	 G2MQ1xSfXX5z/k0AjeCXm5fODjQeJeBoCmlztu5d9aAyHOPOhlqGPXGq6xNfQEZPUHctg
	 EUsohktSDBRFjf2lkXXo1GrcRQwQGzicupkUU97SgeceFFLx/zWH3f04mpKAzHn0QeD9g
	 4nfP7x25newse68iGRv26SLpvIUvXmGI20G/2r5ICJDv/ZA84h7LYh86FMQBMIjre/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=faBZarX+;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="YElV/fE8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54B56606A31F;
	Thu, 24 Dec 2026 12:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54B56606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=faBZarX+;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=YElV/fE8
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO95pVU4163980;
	Thu, 24 Dec 2026 06:45:59 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=BvLvOCvLQAbQqTeOs/lJW99LJWq4rG4BTOLS37K+d
	OA=; b=faBZarX+DK7DbGs6kXwipoL3dkindIANq36VLHrsfRWlsbaV3XvTMxj9W
	+31QwY6A8o7KJIqWAXa4TYWs2QzWLS/8sGBLjd0UXtccmynKAdI6solAl7Uzhmet
	EHLO5zbtWb0OUU4dzYkxU966PcdhAq9NCKCQlAxk/QpWJ4ZfPkdPs2OPH3kGyNB5
	GilNB7vI/wIPVdE+dZwUXeStLO7FcVmfiL5crQ6IakyGKlH8D5mBMW0XrZqYDde1
	cvQa8XuMQD3RQUFwFW+DmjKxviIOcZ1RKgLeZeaUo7sM97uz/XsCIxJvUsnTO/zA
	fSx8fG/YkYdGtnyYx6WPJGwxQ+r+A==
Received: from byapr05cu005.outbound.protection.outlook.com (mail-westusazon11010059.outbound.protection.outlook.com [52.101.85.59])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jrjanmqv6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 06:45:59 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lO4MXLOjNjQc6mrLj4g1wHpntKIdWN0LvOadOaOfVV6DLsMHDAXhw9Y0eaFoOF1YHgttI/cK9kMb1vZrh9TYPmZT8NE1KG7ai3fTCYpxCDGkZpE9AkVOK+8wwzCngNcaYN610G4w7lmujRJCClvKR3r5N1opZOEjVVhxcnrr1NwS6D3lZhXaZkhqw8tVvs6ska0y6W1eTR/f5XcIi89AEGilos5RNOuX4bxVDAij08ZonGIQncG+difrjAK+C+EXIy+o8bJMuGPwNDx2p8oxIDllTMeeD7uLnlDDONtrZXKleKJsHyyphz2qEhfTcj6Ydn4VXy5LQM0w53zsnGvDwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BvLvOCvLQAbQqTeOs/lJW99LJWq4rG4BTOLS37K+dOA=;
 b=ps1e6xk8AnVsFok5zEPqIHCqwGG0SvcqMnYZz+OoskJdKHgfCWYaJbrRwSPHidEFiaHqT6s3civvWy3OiwcK3ExRvBo8yB+sndk4WOr/eYSKewBdiZT3UnRdYA6sFNZjQKFRfx2aatL0m9/EXs8M0lYKD8qkHE1VEY+/d3+XI0fOV+R/CfhjCeZKGPTR6ue+mZq3PHJPsBZ4ZMHIUAThB3jPSJwg3nfwEZ1W6LV29JIpk5Lt6rsvtpYQpSVNexCQiSm4woqMBP8CGk97Mdeet1Zaoo+G6fcqoGcy5TOgYWHMr8+o2hS7Au32gEatW6sDuKWjQPTbawwSxnEGECt02Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=linux.dev smtp.mailfrom=ti.com; dmarc=pass
 (p=quarantine sp=none pct=100) action=none header.from=ti.com; dkim=none
 (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BvLvOCvLQAbQqTeOs/lJW99LJWq4rG4BTOLS37K+dOA=;
 b=YElV/fE8DKhbeXbfnCNRT04Ni/dXMKPMyK9HfId5xjWABqd7P2vzwkh3ABjpRyGEdddhN8xBOkQONYZCQeMil/x8TyQCOT03GumFFDNprgef1m0q5FThiWKEGAnZ07vx0DmxW2T4QMtQcRcEnqcpDFyqodPxRG0J8BlsrE5EsKs=
Received: from BN0PR04CA0013.namprd04.prod.outlook.com (2603:10b6:408:ee::18)
 by MW4PR10MB6321.namprd10.prod.outlook.com (2603:10b6:303:1e1::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 12:45:55 +0000
Received: from BN3PEPF00022BCE.namprd03.prod.outlook.com
 (2603:10b6:408:ee:cafe::1a) by BN0PR04CA0013.outlook.office365.com
 (2603:10b6:408:ee::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 12:45:55 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 BN3PEPF00022BCE.mail.protection.outlook.com (10.167.248.165) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Thu, 24 Dec 2026 12:45:54 +0000
Received: from DFLE202.ent.ti.com (10.64.6.60) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 24 Dec
 2026 06:45:18 -0600
Received: from DFLE204.ent.ti.com (10.64.6.62) by DFLE202.ent.ti.com
 (10.64.6.60) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 24 Dec
 2026 06:45:18 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 24 Dec 2026 06:45:18 -0600
Received: from LTPW0EX92E.dhcp.ti.com (ltpw0ex92e.dhcp.ti.com [10.82.26.37])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BOCii232977342;
	Thu, 24 Dec 2026 06:45:13 -0600
From: Niranjan H Y <niranjan.hy@ti.com>
To: <linux-sound@vger.kernel.org>
CC: <linux-kernel@vger.kernel.org>, <broonie@kernel.org>,
        <ckeepax@opensource.cirrus.com>, <lgirdwood@gmail.com>,
        <perex@perex.cz>, <tiwai@suse.com>, <cezary.rojewski@intel.com>,
        <peter.ujfalusi@linux.intel.com>, <yung-chuan.liao@linux.intel.com>,
        <kai.vehmanen@linux.intel.com>, <pierre-louis.bossart@linux.dev>,
        <baojun.xu@ti.com>, <shenghao-ding@ti.com>, <sandeepk@ti.com>,
        <v-hampiholi@ti.com>, Niranjan H Y <niranjan.hy@ti.com>
Subject: [PATCH v4 4/4] ASoC: tac5xx2-sdw: initialize volume registers to 0 dBFS on first probe
Date: Thu, 24 Dec 2026 18:14:33 +0530
Message-ID: <20261224124434.881-4-niranjan.hy@ti.com>
X-Mailer: git-send-email 2.33.0.windows.2
In-Reply-To: <20261224124434.881-1-niranjan.hy@ti.com>
References: <20261224124434.881-1-niranjan.hy@ti.com>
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
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCE:EE_|MW4PR10MB6321:EE_
X-MS-Office365-Filtering-Correlation-Id: dc955e95-1c1e-48bb-651a-08df61bbd9b6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|36860700016|376014|7416014|261223233116899003|82310400026|22082099003|18002099003|10067099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261028144727099003|56012099006|13003099007;
X-Microsoft-Antispam-Message-Info:
	rewRGcuO4IyW1InnVXEL2SNGvS+UFZn2P9JO4G2kjZOt+aaskiOt5L3/k04dsS5l0939CrmZerLoI6fSFbWiZDQVlWYJzqIFp+8ExDrXMMvK7f1iVXWHAIOkW63jIce1dCiEYOcggqUkodvEWTwFIep2+0CmGYtL+1Aydkw7SLJ4YJX7iXtMg8M+xReCasF5Zthu/ICsdVMvUkTeBaZDqN1aPtS8fK1oZXeDeJmJlxD+BUNNokm9WDHco7L0O+5RXkRqgoIogO9FeCCFSnCvvblIUaRiEcDujkpK7b/ZIbYHRA74i2evFPUjn53TY5z4E15P34mvOCQ5qLKj+cTFrKE4xTmCj2N9m0Aa61vO7s96fKoEvS55yKmUZKKhTjZkFWLZBT4dZs5Ez24iM4EkQ22uUfI1FsO3v/ISMaMI6gK9L44WscN/TLuYthW8r8dLNgvxkmLP+CfA9L5LUxmy4cwr/M3XI7CHVsVBGh3Fi4VnCVOWXMyj27rAyuMddb1zQvnwVrjIhxSgDn2sBTOS5YZYuaNSklNHrfTDLm6GW5lWe5knxEtnq2rvzxWhQnrYGXOsjrvEySRvzedn5w8zmqhGsh/BYby1x1L8C5pMkV4LoX8IPgroWhxU7fXWYu5KCo6H1HT1yhteH7geQY2+Lw==
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(36860700016)(376014)(7416014)(261223233116899003)(82310400026)(22082099003)(18002099003)(10067099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261028144727099003)(56012099006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	c5p64ozlfpkyDTFLCniT+ec+EJIe7vpnAY70CVtWeLljeobh5yA33Myhu61HDpngxfPcXeMNeawtdpnEmvlAskh0WQlgu2ZgXKdgS5IiOINcFbsi4Hz67s7ItJwm9CE5VhoWVMrWhx909W8hEEngZTC2kYJiq/0uMCE3dWCcADZLS4FbZE49iuazPqU4YCmlLicKBcM8jLGE2Be2faNruSD7it/HBOybkTYKH+YaikjO4GWAvDEaxdQonR13bulHEuf6prSVy6K4VNkmdU3B6UwQ+uJSEDGAPywIJDATlNKtXitlX+A8NguegU+IFD9cetLTXRdj0Yyh5tMMKPJB5cEtUzyc27lqLiYbyRZGm+RHvDKEBmjNuB7j4AZtHl+EVbX48IycHrTf6PvUBOx7kZQAIKRNuarozvwVrOhJ5Y1EKoZS0/NXy193avgMf9EN
X-Exchange-RoutingPolicyChecked:
	QH9OcyH8iKKOnB+g5TEdi8dYey5Sveo4miKBwlOFKPgbV3gX9v73IZiJe+hpFUQ2+4gzkBpMmCbSkZj3AAnEjeNVxzG1wHsaPz6m6zgWe3KhFCdPT+lKASAYEM/Fq2DxE3CjZHacFMzY/LQbQm/glVRvcBjeqtdcyBgUOpUV2sxQ+rrffsabBPEmBre48qlILUdXjM0RQBZU+lS+wusW2onp3l2DyPbBXIOq/zbtNsIhsle9AuNio0mC9W6I2hBtMt81q4xWKL4YiIcDr79NUytGJU1CXo+EqRjLE3lvTT/LAHRe/hvfNJm4AnGct5EEx4d7/LDWofHFfPBQe/X68Q==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 12:45:54.8026
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dc955e95-1c1e-48bb-651a-08df61bbd9b6
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN3PEPF00022BCE.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR10MB6321
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MCBTYWx0ZWRfX2Su2D27A8pyW
 kVVmDC3lqjTag7fpHj9wUJDUeRMCeSLj1uToOcQrMohY3/jyIOJfKdQvyZ05Xfp/kdEVrXKj8C/
 hNw4ZMZBfAHu8ZyLdBTEgIyBLC4N0JKACN0EkK/flNLnUhzLbxTPx1FuB04xXZznbRVDLzIdqUs
 +u641Y+NnJ2naZ42K9ITYvBiCmAs39CECW36mNMjbDcd/k4yKLKs6V2FoCjgb9fH74XTYBK5XS0
 8a0iD+Nmv7OuqNn3xLkyFFl1ogG2BvJs+2wD5ToyZhH4tlXYDaCBEInh5TdCXTYQtZGUB6bgkbj
 1dRp2y3FqfKvQrOe/KbeZaYMypRfguHbluqXWTP2tlLs3HMr95a2P0gGwFIoVIL20olRCJalUmK
 JIbwsZ0N4mhhWxb8gmKXLNW9Og6gISKCJq0RGgjGXV04fSyrrUTt46tqlatmyDu13tfYT1XB0JK
 iBHn+NbMBWrO3fh+oQg==
X-Proofpoint-GUID: A8XYh7A8XkJ0zErx3Zki90v7x1Aj8y74
X-Proofpoint-ORIG-GUID: A8XYh7A8XkJ0zErx3Zki90v7x1Aj8y74
X-Authority-Analysis: v=2.4 cv=OeoNnRTY c=1 sm=1 tr=0 ts=6b2d1407 cx=c_pps
 a=333l4QiDdYhx7c8CB7C9lg==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=pUM-KoujPXoA:10 a=AlMIdn_sM9wA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22 a=jwouBfj2j3NM8CExmVVE:22
 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8 a=VcbPWlKpZZUiR4rKIT0A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MCBTYWx0ZWRfX0SeCkg5lsKxr
 9eCwsgTTpQARRpSusHFuQEzVX0t10T+dpoHFcn28RwCqlovm9fB9Kxe9m/9Zk1k+6Wzcx7k+Qiw
 EOV7Jrc1I6hwdiVz3Byd9verOQ0oNV4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0 impostorscore=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240050

The SDCA volume registers power on at 0x9c00 (-100 dBFS in Q7.8 format)
which is below the mixer control range (-72 dBFS to +6 dBFS). Write 0x0
(0 dBFS) to all volume registers on first probe so the HW starts unmuted
on fresh system and is within the valid range and consistent with the
regmap cache. Skip this update, if mixer control already updates it.

Signed-off-by: Niranjan H Y <niranjan.hy@ti.com>
---
Changes since v3:
- new to this series as bugfix, and dropped from earlier series.
- old patch: 4/5 of https://lore.kernel.org/linux-sound/20261126112023.29054-1-niranjan.hy@ti.com/
- conditionally update only if the value is not default
---
 sound/soc/codecs/tac5xx2-sdw.c | 54 ++++++++++++++++++++++++++++++++--
 1 file changed, 52 insertions(+), 2 deletions(-)

diff --git a/sound/soc/codecs/tac5xx2-sdw.c b/sound/soc/codecs/tac5xx2-sdw.c
index 625ee2dca..e379b91f7 100644
--- a/sound/soc/codecs/tac5xx2-sdw.c
+++ b/sound/soc/codecs/tac5xx2-sdw.c
@@ -58,6 +58,8 @@
 #define TAC_VOLUME_REG(func, fu, ch) \
 	SDW_SDCA_CTL(TAC_FUNCTION_ID_##func, TAC_SDCA_ENT_##fu, \
 		     TAC_SDCA_CHANNEL_VOLUME, TAC_CHANNEL_##ch)
+/* Power-on volume, -100 dBFS in Q7.8. It is below the mixer range. */
+#define TAC_VOLUME_PWR_ON	0x9c00
 
 /* mute registers */
 #define FU21_L_MUTE_REG  TAC_MUTE_REG(SA, FU21, LEFT)
@@ -205,6 +207,18 @@ static const struct reg_sequence tac_spk_seq[] = {
 			      TAC_SDCA_CHANNEL_VOLUME, TAC_CHANNEL_RIGHT), 0),
 };
 
+static const struct reg_sequence tac_dmic_seq[] = {
+	REG_SEQ0(TAC_VOLUME_REG(SM, FU113, LEFT), 0),
+	REG_SEQ0(TAC_VOLUME_REG(SM, FU113, RIGHT), 0),
+};
+
+static const struct reg_sequence tac_uaj_seq[] = {
+	REG_SEQ0(TAC_VOLUME_REG(UAJ, FU41, LEFT), 0),
+	REG_SEQ0(TAC_VOLUME_REG(UAJ, FU41, RIGHT), 0),
+	REG_SEQ0(SDW_SDCA_CTL(TAC_FUNCTION_ID_UAJ, TAC_SDCA_ENT_FU36,
+			      TAC_SDCA_CHANNEL_VOLUME, TAC_JACK_MONO_CS), 0),
+};
+
 static bool tac_volatile_reg(struct device *dev, unsigned int reg)
 {
 	switch (reg) {
@@ -1570,6 +1584,26 @@ static void tac_sync_cache_from_raw_cache(struct tac5xx2_prv *tac_dev, unsigned
 	regmap_write(tac_dev->regmap, reg, lo | (hi << 8));
 }
 
+/* initialize volume to 0dB if user has not set */
+static int tac_init_volume(struct tac5xx2_prv *tac_dev,
+			   const struct reg_sequence *seq, int num_regs)
+{
+	unsigned int val;
+	int i, ret;
+
+	for (i = 0; i < num_regs; i++) {
+		if (!regmap_read(tac_dev->regmap, seq[i].reg, &val) &&
+		    val != TAC_VOLUME_PWR_ON)
+			continue;
+
+		ret = regmap_write(tac_dev->regmap, seq[i].reg, seq[i].def);
+		if (ret)
+			return ret;
+	}
+
+	return 0;
+}
+
 static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 {
 	struct tac5xx2_prv *tac_dev = dev_get_drvdata(dev);
@@ -1623,8 +1657,8 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 			tac_sync_cache_from_raw_cache(tac_dev, TAC_AMP_LVL_CFG0);
 			tac_sync_cache_from_raw_cache(tac_dev, TAC_AMP_LVL_CFG1);
 
-			ret = regmap_multi_reg_write(tac_dev->regmap, tac_spk_seq,
-						     ARRAY_SIZE(tac_spk_seq));
+			ret = tac_init_volume(tac_dev, tac_spk_seq,
+					      ARRAY_SIZE(tac_spk_seq));
 			if (ret) {
 				dev_err(dev, "init writes failed, err=%d", ret);
 				goto io_init_err;
@@ -1640,6 +1674,15 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 			goto io_init_err;
 		}
 		dev_dbg(dev, "smartmic init done\n");
+
+		if (first) {
+			ret = tac_init_volume(tac_dev, tac_dmic_seq,
+					      ARRAY_SIZE(tac_dmic_seq));
+			if (ret) {
+				dev_err(dev, "dmic vol init failed, err=%d\n", ret);
+				goto io_init_err;
+			}
+		}
 	}
 
 	if (tac_dev->uaj_func_data) {
@@ -1652,6 +1695,13 @@ static int tac_io_init(struct device *dev, struct sdw_slave *slave, bool first)
 		dev_dbg(dev, "uaj init done\n");
 
 		if (first) {
+			ret = tac_init_volume(tac_dev, tac_uaj_seq,
+					      ARRAY_SIZE(tac_uaj_seq));
+			if (ret) {
+				dev_err(dev, "uaj vol init failed, err=%d\n", ret);
+				goto io_init_err;
+			}
+
 			if (tac_dev->hs_jack) {
 				ret = tac5xx2_jack_init(tac_dev);
 				if (ret) {
-- 
2.34.1

