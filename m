Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123777;
	b=NMQWsfAHSZ8Ttb69NTC0WuWTvZ5dBHv1SYlsgBwdGw+6yz6saKXuWL65p5ZX0XcwPMPv
	 rm+p1U4SCsbbBKn7zPKBqH56ZPxgVilN+9MG8Yhbwfu5wDPz2/UGj88MDczXjVLMaAKyS
	 D0dMvIQzRYatDpZO7/7IE8bEpgN44CtL8CPEJcmucuZHr8i4XtC3LnRY0sjRwbVmnN/GF
	 mf9dSW+vGkFDadYfc4M8X8kXQI7SfCJ/pslVmDxZ1BM7Js70/GEU3GAJe9YStf8uA2HDL
	 3UgeIPJsWgHkVdOCab1LgYJPwYCsQTNXgv7NuSswwmlycnDc0sfoTaU1Iy8Bp8sODqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123777;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=WUFN2QkqpBSyHsp/Qx3Aat4kS2vbcMU+xneZFbWT464=;
	b=RnbJI9QvINsD2HFqdQJlSEP3yeiDncqK4CAYbiA49hCnbgrGKNsF57fjkUCe7I9Esrb4
	 GC8CE5FaDw6WhKySsoR1/nXbzamYc0SMssWAosTgHO/hNy3jUI4ydKrCgj1pleAmUoL36
	 FpOBNW96w+uPiqoF9Th6QoXr9BIaxeOj1+195D6khr15NwHEPEaNdn18Q6vD1fphaSJEM
	 S2ZmD4PyYouZvFoaRZwtYIa0ukvRuwDRSIBrZv96mFVtJRVAhdMUmAq9XHSkVrRQziwVJ
	 og2SFeSTPWdT5Etjtxqoio1HZCjj92Oh++tvL8RwpxRSwHVGOW9Nmg1IWIuGbxJemFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=AjLlOYvW;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=O9ZwQq51;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDC1606A332;
	Tue,  1 Dec 2026 11:16:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBDC1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=AjLlOYvW;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=O9ZwQq51
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1B1Mnd2044366;
	Tue, 1 Dec 2026 05:16:08 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=PODMain02222019; bh=WUFN2QkqpBSyHsp/
	Qx3Aat4kS2vbcMU+xneZFbWT464=; b=AjLlOYvWJPzdkIILu0vHeoiijwvwCQCh
	zqdGOezy4V6XswIXrb0KzOpQgzipa0XE3z4Cmx5U0p1xZ0u77faonrNy0Q8Gn+Hx
	hU7kh47oosFJoPrfTg/+mvj15m0V9RGAXKXf1VlH81x/hXO5C0pIxWEkIMoBy3lM
	9KYas4ercTuNxHZI4+LjfScdQA6fLlEfAt83Da5Zt40E+ZBI17o8adsh3fePR0An
	1JsRxjhCG7+dFgA4fgo7D+M5nKtgGft+2/60Fd+sMnIoEvW9A6cGsUdB4WqURONr
	aJEUoFFZ2FLrnSo5GPbW/w5oWen0R7J5G08OqWeXjCXjwDjfFW8ZGw==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11023135.outbound.protection.outlook.com [40.107.201.135])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4j7v91by0f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 05:16:08 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VtCGlaIYI3l9AMrAHwtJk5tRQL6WOzZGth81qv64CWfUyHCNLfvXSunQ9uU35y6SK9yh1jEGrXFjZIhawU7hIRAfiexQDlLmh2nM/s7WLBymzuAsngITIk19YhqOtrdNU8+pC7dCjGdZoa8fEh5IWWqtboIUzvbvi89j+31pRNqCtGzfRA1/WBri6dAvuhfosqPJTuBUqsSaa4A444OwmupQcRgwE87PeeDBuJmgRRXFmgpTyUjjHdknJy4gaR/5fmftXKH0rQ+YVRFOE27pz7U7Pgqs/LgdLu2Smyh/6YJw1mPxUaQfyFbs8wHs0rbdoDHQrHNofidGm+i3tTGEAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WUFN2QkqpBSyHsp/Qx3Aat4kS2vbcMU+xneZFbWT464=;
 b=mOK1ess032kolHplXgdAGUTMmEAeVIB4gYxyNTYjyvCOfp++DseV7pkbwbs/8Bw01yPDnu29i8tGgTSycFz9rZlkxFn0+8u3tbhytcxm7sSafuMSFHgbMaKzl4ho4mEzYp04KrmALQg+ErzXVzvCfEx/7k2cWURl0gG4R6sfPD4ihdFflEnKmi+OBVl5vJ805vFuikYjRQu4iVzVTXyiS5yY50VUj4NARou2N+jOw4A9dkPSH3oSVUxt5BXcMD/PJYxAy/+VFl8W7mnwTAjh2h9+9w+KRIzOexKiwG9lf39ulDfmn83aTiWfojUttWXFGekPRkb581mp0u9QOfMwpg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WUFN2QkqpBSyHsp/Qx3Aat4kS2vbcMU+xneZFbWT464=;
 b=O9ZwQq51o82DCxVQYp3eV1M3RwqYVYVxwFGN0Fmbz6MshgX+vf0A8ca7EbaWP3VnJuCB0I844ce/77LLM7pkewFN5T0f3iVwnOmUDuMaK265C/cMS2Wd+uc8pSVxA1Q6wfkEP/eWvKuWFgMjeMGAdfJepqHD3T8xMmdtUj6KcUE=
Received: from DM6PR07CA0131.namprd07.prod.outlook.com (2603:10b6:5:330::19)
 by DS0PR19MB7837.namprd19.prod.outlook.com (2603:10b6:8:12f::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Tue, 1 Dec 2026
 11:16:02 +0000
Received: from DM3PEPF000265C2.namprd03.prod.outlook.com
 (2603:10b6:5:330:cafe::52) by DM6PR07CA0131.outlook.office365.com
 (2603:10b6:5:330::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 11:16:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 DM3PEPF000265C2.mail.protection.outlook.com (10.167.23.183) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Tue, 1 Dec 2026 11:16:01 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 74776406540;
	Tue,  1 Dec 2026 11:16:00 +0000 (UTC)
Received: from ediswws06.ad.cirrus.com (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 5AE3482024C;
	Tue,  1 Dec 2026 11:16:00 +0000 (UTC)
From: Richard Fitzgerald <rf@opensource.cirrus.com>
To: tiwai@suse.com
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: [PATCH] ALSA: hda: cs35l56: Volume/Posture controls don't need to wait for dsp_work
Date: Tue,  1 Dec 2026 11:16:00 +0000
Message-ID: <20261201111600.458478-1-rf@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: DM3PEPF000265C2:EE_|DS0PR19MB7837:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 77b7e57b-8307-4121-1efa-08df4f9c7bbf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|23010399003|61400799027|6133799003|11063799006|16102099003|261009223027099003|18002099003|56012099006|10067099003|261021123027099003|261026121527099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	r2SkwdnxmtApxKuOPke1xB2/uT7tJCOVNbjkTkZado9WgsWBawbxKoHWD6zwkYD1qNURzgYsvCO7THeAsZS1mm6Za1kCe+TArTzprbNKZs8x0fiiMY6Zyzvv+x4jsfniBiBJWTXlsLwnbaSNJuHHXPVG7/v8vCA3ynwslnLSTzxmF+njUjTkk/Z1zkUDvy6peAYF7wIHhhodR8dGstFWChLRmtZP0Xycl91ozxxshPAgcJ3L9lkPCFDAcmT+3u5qEbuim1JD+Dvx81gQzJ7eJytmjFFoPGeF3PxrMhvRbAnn/p98v6Sp4a1z77YYxmWq5j48oZHt9BIU4nuw4ndV39p9OL87BzavHa7L54M/cKDwbtk9LlS1Ofmfq3O8CK/YBeSm/wYrGgkceuDzCOwvPwHPTg4fy5Q5TRS/kdIuHuTYVVhYCbGBokEe2T8ki3GCAXibEwwWwszohP0qcbj7jT6sE4/YMwS/oECN2vR4t0d00NsiLoh10+kLNNM3Jy9u3mi6U5oba1e4AJ+ENb81369HFuz5uvDgmmmex1js4b4etYJ/7DVeJJmhFjnvsyhnyFyIEj4jZG/bJXUsWgUoPorIPvUFLqiU/qfOFoxxb1AsoRvr/gCaKnFlBFmE9uJaOhyy/UFkvb6nlGn+uXDYicdy0zVo8VDU8fmdjrJ8ke8FoSKvK1lQZ3FpLu6DMa0Wp6K4v4SMv9mi3pqXjVugxQ==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(23010399003)(61400799027)(6133799003)(11063799006)(16102099003)(261009223027099003)(18002099003)(56012099006)(10067099003)(261021123027099003)(261026121527099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	fLLJAZXdgUu2vu2+22XSytmpNUh6itBMQ0+g8WWGwKW2OH36ZqgIuSbRWOQ8ZG+KOHTqZT4gUUeIl16cGJfke6eR3OMeqZqhUdMVu1SNpHaVzBjj2cPkBqFHmMuv3MVS+72msuaUM2+mSWtTu1a7teDrjw8iKvif2mahNdRGLCATpF+MUcsSPs/zPONfyK477xn+hUc472S1rD5E0Bwd9nhAMKPndOjs7pc2Asy4yXKv5k47/EiIcngV1hyi7Zd7k+tsZytCfDSH0svzK5QAlKYJLAuvSx6PJ8TEOtf0Lc/M7R6DSM3nfQMGDcLB7nWewH71j75Qxqtv2Pu4QTPu05U6iGkIad+q8lfASnuGoZZuk5qB54HiHDtBQTqH2bk7zqXjjcVkCw9C4n62criHxRVDiElbQKq8jcOCx/+H58dFT4O8EH/L7q1klLWBYP1v
X-Exchange-RoutingPolicyChecked:
	BExYq05nxtuVMSGp604F+4ZrZjjNQsYuolwnh11Bmk5vn2GUQU1R+0eE/ZowKp/IeQ47NwedC0bjCh6X5+45eXTMDhHiBpFHsEHK/1AKsh3hsb+lzJqUEjQMzJuPOEZGX7/ON+pizay7/9TL36cP1BdiUILJ5WIwZ1Pmux3FTHZa5wJe2dwoOhjwMwkAhkNbgqLv3b7hgDKPOCFGK2OHT6QzC9Mx07nTD/7sbD6JEsBjLRrnqIMlzA3PBTRfql8APYE7nn1KXBOjrsBVw1yJlZbLhvIRacsJgXHtPplMg/Rd+2YG2r6mXbKjRavGEp8cSnu1I1ytDbqlG6ugnijBbg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:16:01.6746
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 77b7e57b-8307-4121-1efa-08df4f9c7bbf
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-DM3PEPF000265C2.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR19MB7837
X-Authority-Analysis: v=2.4 cv=SvsFe/O0 c=1 sm=1 tr=0 ts=6b0eac78 cx=c_pps
 a=TbD1l2oU6eC219p4blkGNg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=VGde8pRBvnM5XGpS2RMA:9
X-Proofpoint-GUID: QK4o36Wjf8bmcl2BXBqvd2gB354x3B_v
X-Proofpoint-ORIG-GUID: QK4o36Wjf8bmcl2BXBqvd2gB354x3B_v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NCBTYWx0ZWRfXxTKig2kj+UaM
 CmXZia8AChMrya30fQA9hXRL4F7IseY2A1wBIKMXRFEDh6LwvH8R9YJN9bR2UtxF+0fW9EkGPJV
 XSF6/3iWGdZL/iz67UfXPJsnhJaHOEk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NCBTYWx0ZWRfX9+Gfr5n7QVcG
 fsRpdLRPD5e4EzJevnzk+iPZjgQCUZ/N8fE1RJbl2KT21/yrZo36hGzMfYcOTmJQ/vi5MQBWkQe
 pE1TrxbvSZwspv5fPMk5kTSaErsrsN9njLqZrt1IQzOVYNmRA1uy/Y0ye9aND5BsNtg8cgZGhUn
 0yU8k/v2zx5KvYq7OknuYYD7vEajeoojJzTkKI0xLpkuWzeDAE7nxmm/UDvYYqSjtikXahP1M65
 u0BNzPVhoQyviSKR5E4PG+SCg9SYd/6sKQKKcsTpHhE9aUYg8iUGmK0Jj2fhjTlgsWAMjpkpGQi
 olQPoVhPZpZQXc4kj7E++6C+5Huxqfy3rs6W6DYBHunMy3OTQbl3po1a9yCeGwg1nCcUpQi1v2Z
 tuJKmNw2TcOx2tK6NmmrcF+wPuodAG5lWCuHbPj5eGgtFFCYsVNB/wf5hNGNgxS9//GN21C6/hz
 MClyCTOBINlhOrpovQQ==
X-Proofpoint-Spam-Reason: safe

Delete the calls to cs35l56_hda_wait_dsp_ready() in the get/put handlers
for the Volume and Posture controls. This wait isn't necessary now.

The original reason for the wait in the get/put handlers was that the
downloaded firmware can patch the registers to non-default values. To
avoid the regmap cache getting out-of-sync with the actual register
value, the ASoC driver fixed up the regmap content at the end of
firmware download. This meant that control get/put had to wait for
firmware download to complete. The HDA driver never had this fixup code
so never needed the wait.

Commit df4167d658d4 ("ASoC: cs35l56: Patch soft registers to defaults")
already removed this fix-up code in the ASoC driver, and instead used
the regmap patch to set volume and posture registers to a default of zero.
When HDA driver firmware download was moved to a workqueue in
commit 634f3b4e7dde ("ALSA: hda: cs35l56: Perform firmware download in the
background") the wait was added to the get/put handlers, copying the
behaviour of the ASoC driver. But this was unnecessary and the equivalent
wait has been removed from the ASoC driver.

When the amp is rebooted after a firmware download, cs35l56_system_reset()
puts the regmap in cache-only and this is only released after the amp has
rebooted. The regcache_sync() near the end of cs35l56_hda_fw_load() will
overwrite the volume and posture registers with the values from the regmap
patch and then write out any non-default cached values.

That means it is safe for the Volume and Posture controls to read/write
regmap any time.

Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
---
 sound/hda/codecs/side-codecs/cs35l56_hda.c | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/sound/hda/codecs/side-codecs/cs35l56_hda.c b/sound/hda/codecs/side-codecs/cs35l56_hda.c
index 5982eebae152..ba0872ec7c65 100644
--- a/sound/hda/codecs/side-codecs/cs35l56_hda.c
+++ b/sound/hda/codecs/side-codecs/cs35l56_hda.c
@@ -242,8 +242,6 @@ static int cs35l56_hda_posture_get(struct snd_kcontrol *kcontrol,
 	unsigned int pos;
 	int ret;
 
-	cs35l56_hda_wait_dsp_ready(cs35l56);
-
 	ret = regmap_read(cs35l56->base.regmap,
 			  cs35l56->base.fw_reg->posture_number, &pos);
 	if (ret)
@@ -266,8 +264,6 @@ static int cs35l56_hda_posture_put(struct snd_kcontrol *kcontrol,
 	    (pos > CS35L56_MAIN_POSTURE_MAX))
 		return -EINVAL;
 
-	cs35l56_hda_wait_dsp_ready(cs35l56);
-
 	ret = regmap_update_bits_check(cs35l56->base.regmap, cs35l56->base.fw_reg->posture_number,
 				       CS35L56_MAIN_POSTURE_MASK, pos, &changed);
 	if (ret)
@@ -309,8 +305,6 @@ static int cs35l56_hda_vol_get(struct snd_kcontrol *kcontrol,
 	int vol;
 	int ret;
 
-	cs35l56_hda_wait_dsp_ready(cs35l56);
-
 	ret = regmap_read(cs35l56->base.regmap, cs35l56->base.fw_reg->user_volume, &raw_vol);
 
 	if (ret)
@@ -343,8 +337,6 @@ static int cs35l56_hda_vol_put(struct snd_kcontrol *kcontrol,
 	raw_vol = (vol + CS35L56_MAIN_RENDER_USER_VOLUME_MIN) <<
 		  CS35L56_MAIN_RENDER_USER_VOLUME_SHIFT;
 
-	cs35l56_hda_wait_dsp_ready(cs35l56);
-
 	ret = regmap_update_bits_check(cs35l56->base.regmap, cs35l56->base.fw_reg->user_volume,
 				       CS35L56_MAIN_RENDER_USER_VOLUME_MASK, raw_vol, &changed);
 	if (ret)
-- 
2.47.3

