Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797248351;
	b=XI4rt88u36cmkjgDC+XncZ7QD+XzZQEei43WYhZyXlNy7zqfpvViFjR9R3KI5Mqi5o5S
	 r9970cEggqr2oDvu2BBC09+F+3l3RLnEWUluycSj/xRWdu/VfREnPYk0c307g4+egK0qT
	 A9bemXCPZxVSDgIr9vqvjC6M07M2G1t9ARmWH39IIimw7rQTMM3Q7JrcdGtDuYtDbJdEZ
	 b/0zCEvTyqRbaZFkOF711qgpipxKbZo+xEzHdFJwVc4x2Zj4DRZjF/e376oyRS+Yav5bI
	 dBGmNlZUK/gOfFN7GozJ05MLGidLMLLEjQ+9n82F2WKbjXvUX/kQJPdXv829BsYsEQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Reason;
	bh=wQ+d3ZnobLWMtUnsT79hIrst2iyWveKl6MmhXcOaKgE=;
	b=nCtiFF8z6Q3x97jG+H3BgeWtAO/xJg9DQAMCAd5R5L1M/aicOgjtSAzvX7iRCBUZQfK/
	 JvuCgOcjJC1dnSI+me3VSjQgefKpvWtCwCZG8+E1DLIBevR60f8LeaPEJy7cKKZSf8xsW
	 /JnQD+LVfiY92WU61hEpMb4Ocahuco/Exaxxi0lyFQT3Ow48QZnH+jqW4VQPoyh87R++i
	 x6P260D/xQ5Jj8mF/gQb+rCItQWlpa2c9AHulgPY661EgPCAd7dYXnDxuqNTk4qxuaIKu
	 DOQk88MALynrFz+5Pj7e8hOyA5Avw35U6Mofs9qjshJnluUdLPSP3BJdDg0NvdRtZJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=RMVXc8ba;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=L8o5IfbU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFDA606A329;
	Mon, 14 Dec 2026 11:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CFDA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=RMVXc8ba;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=L8o5IfbU
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEA8SuC3410839;
	Mon, 14 Dec 2026 05:38:50 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=wQ+d3ZnobLWMtUnsT7
	9hIrst2iyWveKl6MmhXcOaKgE=; b=RMVXc8baDG0DjAiLKDmdJjem3FnL5kbYBi
	uLT42MpOcFmJcaFDIUQIDQ3BOKcE8D0S5fKqKCGtll8eywhE7038b74OZMfpzAY+
	ANk3ros4GngD0XqFSrEcV23qlnb9k8+BjXw9PoSTALfmdJrj4kPLeB20nb+aYWvI
	fRXz5OvwIFPTXB1qBEmt0TUFcmoSZVzd+VLSJ/Een+hWWwpPrGfURC2vtRSvObnI
	vlUOJcSLcNUWcUqXd8x16a5i3cPjI9DOdAykC4OE3agL4SK81unEdi655tPTicDh
	dXt5/XZByiW+2cOwp8gu8MVz5yhrARATaC0wPKIeCyNmpwuyYjTw==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11020072.outbound.protection.outlook.com [52.101.201.72])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jh4jbt1pn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 05:38:50 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ndq3yL36+67aaMB1mkza++YUj2Qf97uuRaI2+idjLXhqQGdkC+jdQ1ZKPVBgHDueAD0XtFmxxLdiBnRgctCdrphSlF1rsPYpYgAWQWjsFBudFmiFI8ocWjIOotCqaSA6hywbSYsHc64WUeDbjTVknBQ+ncuAR2KA427Zq7gJVOrUhuEQiJyIdaZEWhP6ju2wLnkeFSLN/pa+Iby+cPWnK8D9kf7feIAoRkpg4VNbFCVmO+uRr01E1bqWhlBueZur3XCQY/1t8oWDI8wN3Mb7Qroe61KlgUjJ2ktibzvzqzWmsHEf3R+xS9O8WK3YGCp/w5TADIJcNwBS0Rf09EF4dQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wQ+d3ZnobLWMtUnsT79hIrst2iyWveKl6MmhXcOaKgE=;
 b=XuIpQzEd+mUE0WNQjhUjDbK0o+2rFzDKKwLDutPWg5pk3MWDMzSlV3RnPzqdQN6tTvgpzbc463SVhNJmg8q3Pp6qM9uJ6aRrX9aDkRgw+HVrnee7QaorzAb7Ws7MryLIdA/C1WdhPOP2MU8bSFLvyQuD+ZYhOevA2s+cgg7OpWXveRgjmy0D4LeGG6YUFmrB2R+bkE8s1PKFHXm3BNiVA4zywQXnOB8vzELJyyLlBWnm0xCpbDfe4kVwVmPKQ7wd26Iy8gf8FOnP6iGtdBJ6jNEyRvWs8lLaertk5EkkaKu58sIsS7GFFMqCI5pnCFMiUipKPnfQSnKYTqGRS0j0ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wQ+d3ZnobLWMtUnsT79hIrst2iyWveKl6MmhXcOaKgE=;
 b=L8o5IfbUeW4ReIU49yPa3EGasXC51PskLUQWcAci41mRzJUYIltlEdKv8U7qA2Yx+5uTfqRqRoX3aJlUKSyueLjaOYdf+hi7UDaZ/0QcyEzlNlTdYpLcl4UbYRSXxREr+A9pinZiyENPdKuyCciu1YQazGN8FBEmtjN6/DielD8=
Received: from BN1PR10CA0005.namprd10.prod.outlook.com (2603:10b6:408:e0::10)
 by EA3PR19MB998242.namprd19.prod.outlook.com (2603:10b6:303:2e6::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 11:38:45 +0000
Received: from BN3PEPF00022BCB.namprd03.prod.outlook.com
 (2603:10b6:408:e0:cafe::92) by BN1PR10CA0005.outlook.office365.com
 (2603:10b6:408:e0::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 14 Dec 2026 11:38:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN3PEPF00022BCB.mail.protection.outlook.com (10.167.248.168) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:38:44 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 2C4EB406554;
	Mon, 14 Dec 2026 11:38:43 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 14C7F820273;
	Mon, 14 Dec 2026 11:38:43 +0000 (UTC)
Date: Mon, 14 Dec 2026 11:38:42 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: David Rhodes <david.rhodes@cirrus.com>,
        Richard Fitzgerald <rf@opensource.cirrus.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: cs42l43: Cancel jack works after the interrupts
 are freed
Message-ID: <ax/VQnZna01jV498@opensource.cirrus.com>
References: <20261210080313.1650-1-yuanfuxie@stu.pku.edu.cn>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210080313.1650-1-yuanfuxie@stu.pku.edu.cn>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN3PEPF00022BCB:EE_|EA3PR19MB998242:EE_
X-MS-Office365-Filtering-Correlation-Id: 1adb2c21-b8b6-4bce-38ca-08df59d6cf22
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|36860700016|23010399003|82310400026|61400799027|18002099003|22082099003|16102099003|10067099003|56012099006|261009221227099003|261009221727099003|261009220027099003|261009223327099003|261009223027099003|261022075727099003|261021123027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	cElK+J5iu0fmWbD+LrmTqnG71NBiUl5KzdtNdbNn+ZHMbBVFHlw7bTjkOFD96OfmKVX3Kz7TeCzNheL0qFaMB2edW9OpflTDake43ZFH3j3K0y9XemZr1pas7cV5gc4OERffEB7gynSnqTD8WIHcbqN2SIia2HSd4Xy/zQTMs5D6p6tpOVn+jToMp3xnPTY8R/jpF0nAHU3hNNIoYcF+Q/EsdutOi3f0Qmp8KzyuWOcz7K2lmqDFSTiBCxkUqgPHwBKZgMAKy1k4ODSSdqq6Rc0fg25DTtW6BBkaMzkDJVS7cmyF6jde3i3GAS7iI8m5fQvvgsxZ1aLXOalQmWq53Xy7W1RFo54k+cGgtDFG1VRG6iRjVJbwLYeTjU/Zu7APgNgvuiKkS4E3HtwqXgtuJQG9jWBGa6SFf349NupgE1T25exJk0ZjHGpOIfvYV139Bj4wKpaanZmgN/N5ew5LJ+9H4v1K0buBn1ec23uJ/9kX/Ws50sj08t5NNkgVrNe5UavKz/9wsAOK2kBKuhtXpkjhVfGgZHWYWosDFg4BXsEy1yGTf6vUN05VfBGOQZY2gmcXRq9j603tiysbYxIytTs3xOPW1L+PzbXG3uNMRlyFTJp5/z3ssN4i/78Te0/timZ9dl+5JLqeixPLIzt5RI/tNkKrXkg+ATIWokZtvWB/fWkTN7UyxAxguFZXWch37ijWhpk5aVNPCWNkSwxJHQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(36860700016)(23010399003)(82310400026)(61400799027)(18002099003)(22082099003)(16102099003)(10067099003)(56012099006)(261009221227099003)(261009221727099003)(261009220027099003)(261009223327099003)(261009223027099003)(261022075727099003)(261021123027099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	bpFbdfr9Dko10b94FVmNd+av0mWIKMd5b3NUdki5ii5RtDUCBb4wtjyHA0UfutA0FS1p44j+rT7WCOJoKjnbiNLiOC3+30ZAbfM9WrP0NrSZZ0qM9/YieYCBhJy2O8LivQ1qQX0RITI0AzHWaaMvXYoKals38dKGizOW5mYvcB8/Hw1laZ3Dw4sVJncOIvPM6ICHzwPdEUZCrADFrA9aQIHkPy7N0hgGrxzmL2McR1LuIy7XHSK4LrXxQMkTklxkXniU/hPUl3/MpQx86D0pxw6JjjiIsSMn5071JyzMnwJTA++HmA0H75EbaWgh/iLmTnOgk9lkCgCaU4Pt1d3N2wJmqAoqcxqv0MRc4ZdI5srn6zrq1c6UwgmtdQRbFzuJ8qSX2VZtCRdj8SMXuNuXB9++GamMi6ZALolk2cAA3BAuwSDBY5pvZZRcEfquc4pG
X-Exchange-RoutingPolicyChecked:
	TxAmkzDTad93CDZxjPhob+694R+sq/nj9Yml9da5gVVeXLyP87RhSmb4XPYXgpsfjx5IKKsZRBVIDUkmKBbFOq13aHle4NZIuFZk3bORLpSvH9WDJcvwVuvP6n1Vfh5TVv5W9YUTdUPJ7JZ3PzQSIUUlUp9Vm+67SQgR4tWgk8081brAdvg5pbR2kjO86deHQ9rf4AuRL3/kjgnKbK5pyL/w4K4bsMW8vQxmp8mRioiaofVf9+lOPxDLBaIh5F4UTcoUsI+AyAMPN7SIFk44sm9ubmlbz5aW9gAeZ+EMXvW/YSYl1/0HIXuyhcqWTHKUaoUbLWeohQYETww63RGFTQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:38:44.0683
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 1adb2c21-b8b6-4bce-38ca-08df59d6cf22
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN3PEPF00022BCB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA3PR19MB998242
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfXwE2P8IJ5GNMP
 3xO5IGgeCfY3NHchXHyC0jA/wAdBEg5q+ZJeaaIUNQwKb4YzSxSDF5ooZpm6Km5AU3I7TpASx0D
 XUnc0itkIWt+imVytwpzTWyDGRgTHpMMs0KwyM8uFkPp4ij1oVMa/w7y+SDGjA8+MfnbLoKW5G9
 53YTPsWngYXBQeQmZuQjXx3Ap+ftYVY0u1u62zNib5YGRjCPlGxwrLWMNTg3QoM9quumxAWcgyc
 wHcJqFcWQAdHiyvRiuLvCMDUPslsXfJDunWxoCfC0RlkvJ3BMbMtCARdMxgU9gB5Bjn57LyKqIy
 WSWPtB/gZ6fUEihzSkwwyDJCtKXwS5FiKiD7Wq8g+6uEjWjJgFOG8W0c5bqYyz1MP/cXW7dBz0a
 51tS6055JokSoGmdQ9fTxGOTcwfTIsLDLMy4ZXwsZMFEUy6j5FxgPy3SeCyVkr4dinwJXpb+Sg3
 GklWyUlPm2eT6UmSO2g==
X-Proofpoint-ORIG-GUID: 1HJxxJbNp7D1oa1dmx5a4L_JtdgbWeP2
X-Proofpoint-GUID: 1HJxxJbNp7D1oa1dmx5a4L_JtdgbWeP2
X-Authority-Analysis: v=2.4 cv=VsO2kO2n c=1 sm=1 tr=0 ts=6b1fd54a cx=c_pps
 a=IBJHqVCGmmUWI27oiwGTEA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=qheNN0yxqoJUz7khVpYA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NiBTYWx0ZWRfX0G+4JSVVgD5d
 PQQPKbXtGu45TwV6BeDTXuF8FuQrKA6LNDKRKV7oj4rQ2zFIO0UJk0469GrIh/pS/zeU4GtD5Yh
 M0X0jAPh6ZwHDg9rRoIGA8N7my/DxZY=
X-Proofpoint-Spam-Reason: safe

On Thu, Dec 10, 2026 at 04:03:12PM +0800, Yuanfu Xie wrote:
> --- a/sound/soc/codecs/cs42l43.c
> +++ b/sound/soc/codecs/cs42l43.c
> @@ -2724,6 +2724,15 @@ static int cs42l43_request_irq(struct cs42l43_codec *priv,
>  	return 0;
>  }
>  
> +static void cs42l43_quiesce_works(void *data)
> +{
> +	struct cs42l43_codec *priv = data;
> +
> +	cancel_delayed_work_sync(&priv->bias_sense_timeout);
> +	cancel_delayed_work_sync(&priv->tip_sense_work);
> +	cancel_delayed_work_sync(&priv->hp_ilimit_clear_work);
> +}
> +
>  static void cs42l43_disable_irq(struct cs42l43_codec *priv, unsigned int irq)
>  {
>  	int ret;
> @@ -2822,6 +2831,10 @@ static int cs42l43_codec_probe(struct platform_device *pdev)
>  	if (ret)
>  		goto err_pm;
>  
> +	ret = devm_add_action_or_reset(priv->dev, cs42l43_quiesce_works, priv);
> +	if (ret)
> +		goto err_pm;
> +

Would probably make sense to use the helper from
cs42l43_codec_suspend(), saves having the duplicated code.
Otherwise I think the patch looks good.

Thanks,
Charles
