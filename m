Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797268610;
	b=JaqjfTPpY9Ghz/M4fPgDRbREWqNKfJM68xMBpJ+ubFoJyRqB/ulTNFsUUO4PBluOkFXV
	 RCSzSY4OIdf8uHcCKwPzFRvtvt/MUdQW61CI6WPKYygVXOMlKSnlIbdsVX7QUmMBdxVzW
	 eU59I6ieJjRVtSBfwO+iw9ofIo6vdGBGw2FCASCAd0dFNVgYkqSnZ9WwuybPSbuoL7of2
	 uMCJVNQQWjN0qF+E4+OZii+3Z2hyFp5ThWFsT8MTmQGiuNP4dKyqfQXfNGSwrcJ1/k3iz
	 ds0J9MaXAAc9NJlG38jDxv9Hjp/vUKtWo/fKMFyKVxYm9XglAUMYPQiNW3TBDHHfW5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268610;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-EOPAttributedMessage:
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
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Reason;
	bh=qQawVFnf01N0NqR5+ffmIkhsZE0Gxqs2/W8JpQopkBc=;
	b=ufzEmxjMTNwgoXSbx2AbA9rUJ3bFrYNgOmnZb4ZVXiY2pWHtHLrN5g81XbYMg6iT/v3H
	 QOWQtvULRiaAxIMBv3L5f1KXb78lqVYlmOXrgZZc9nMJYRXppHGVUCRq64YLsFuuQHjWm
	 uJyQ9p3t831+UGJOr07fyVO9PCAwaig5ju2Rd0jRSl6WfHXa80tXbLFUHaGro/L1st6j8
	 uCPMB7NC1En/Y2aflDoCQ+Pz7e7zoUxH5D8pWyyhzzQYz+TGA9A7GEm7vsHvjOI9EV/5L
	 o6hcvDkWCUsWsbTIYwgCbLJLzu1gJHNmevKLgyjWj7YPhP9pVXZh7/VDunwF4acuHkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=bYpNLhpw;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=0R4QzSZi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F47A606A338;
	Mon, 14 Dec 2026 17:16:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F47A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=bYpNLhpw;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=0R4QzSZi
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEFlq1N3958314;
	Mon, 14 Dec 2026 11:16:43 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=qQawVFnf01N0NqR5+ffmIkhsZE0Gxqs2/W8JpQopkBc=; b=
	bYpNLhpwg6sMOt1NCU92q5qA/+AamYi86OGs3gfgdzIJeyqUpTQE/yt0DPP2SLgq
	1wlWeWrg7/wSUMYEI1B5PbNjxECNVwi3Oc9VYLlwpRlLDSOaS+vzSD1hksJWYXOu
	mq6SzXH4zNg4GzTAAM2blMXaZayQJSt9xmQdkCmQKQlPFfQtj+GDAAoah8D96y9T
	QKM699+U5m+CjpGtEC49fXDuI3Ifnsr3ZNDI/TNhtzTLpUWDOYeN+hSXPrTBJ7ms
	awKv8ZhRaXFTnc00kQzOV815K/Z20FQWBK3WnjEBBuAaPTDbcRBZAB2bQbnQGZ7r
	bQ4UwA+gGvWYC/3GYhqd0Q==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020076.outbound.protection.outlook.com [52.101.46.76])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jh4jbtk9n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 11:16:35 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HNadCUShd8dgc2H5vL1/xXMtopXQiCSbgw9plmRSUJ/feeUJnuFVfVD5VbVQpu0RAwKOKyR881NSkm5MXjAraev/bPmlUguTJ9mb06Sev6z/BsWVcvS3VGDFfMJZmEWRVQvqiyRtAz7tVCtq4JGpgJzj3XcSNbBxGOPfL00cC3DkEqnQ+jmx7gS6CRNIN8g8YEMS2C70QK+pc/I5T0OWFeGDdjX8uoQ9fXmT2TRCEdsIk1Tmklgj+Rm+RGv/9ynf7M1gHBkma2eP4NY8WYHcOKEgYGaYNoHBz6F5UtgO1SQHFEUUA4/BZar6838Y9pFR6C18X8Fl1RE+RItQHzhSuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qQawVFnf01N0NqR5+ffmIkhsZE0Gxqs2/W8JpQopkBc=;
 b=wtamyVA6HOF90SB8adoc6vyAhySPxGg5RccnfBtikW/GwGYUKYNsZrqk8ODYHoSJX2LXF6WqpCEyQdNOBUGJJV/jGOSrsfRvUUa/+qUDJ4XT4neYYNf/PRa6sDrLwdamWhUUUHEHBHqK4RtyTqhFoL6fT8thw+gKeJDLtDTiQ11Xb2s4zsMdWUHriOXBgwswciVXyW1BauSpngiOF0Abwrb+0virgnbifam1r8tZWyy17hXeqp+S4JFzN4WsqZ7p+paaM5gQYEZ44qagtMnFKqV/E/HS64n+QypkJeft6wp73F7l5aQ7YGC/1ZcuwhFZ2evD1Frtiokxis5crH+4YQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=lists.linux.dev
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qQawVFnf01N0NqR5+ffmIkhsZE0Gxqs2/W8JpQopkBc=;
 b=0R4QzSZi9uR3Hs2Mrxe4+HRaIjvBFlRO0DtHaP337rlaV4CeCqDtoTinfBbXAyL0QA0r+GUaLq+YGeKjsJP6RBTH07onlWtCzCcUwIII69Z7j4R0z+qIg+zoh1Us9i9HTgPKO27Nr4PrPbj30Ucf4OJYjGyPUuLU1RWTjYvAnBk=
Received: from PH8P222CA0002.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:2d7::31)
 by PH7PR19MB6980.namprd19.prod.outlook.com (2603:10b6:510:203::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 17:14:31 +0000
Received: from SJ1PEPF000037AE.namprd03.prod.outlook.com
 (2603:10b6:510:2d7:cafe::17) by PH8P222CA0002.outlook.office365.com
 (2603:10b6:510:2d7::31) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Mon,
 14 Dec 2026 17:14:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 SJ1PEPF000037AE.mail.protection.outlook.com (10.167.244.183) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 17:14:30 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id F1A77406554;
	Mon, 14 Dec 2026 17:14:28 +0000 (UTC)
Received: from [198.90.208.12] (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id E7290820273;
	Mon, 14 Dec 2026 17:14:28 +0000 (UTC)
Message-ID: <1a30f815-ef48-4e90-b6a2-3b81e79cc74d@opensource.cirrus.com>
Date: Mon, 14 Dec 2026 17:14:28 +0000
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] soundwire: Remove bus argument from
 sdw_extract_slave_id()
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org
References: <20261214165217.368627-1-rf@opensource.cirrus.com>
 <sashiko-outbox-269097@kernel.org>
Content-Language: en-GB
From: Richard Fitzgerald <rf@opensource.cirrus.com>
In-Reply-To: <sashiko-outbox-269097@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AE:EE_|PH7PR19MB6980:EE_
X-MS-Office365-Filtering-Correlation-Id: fec54482-3b7e-493d-237f-08df5a05b750
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|61400799027|36860700016|376014|82310400026|18002099003|22082099003|16102099003|10067099003|261022075727099003|261022105027099003|261026140227099003|261021121427099003|261021123027099003|261026121527099003|261028144727099003|261102123227099003|261102130727099003|261009223027099003|6133799003|4143699003|11063799006|56012099006|5023799004;
X-Microsoft-Antispam-Message-Info:
	HixgBXYXYh0eibUnO/CedjmoSRdkmM2owoe2nRWES/wsz2PXRlkMn06aOyrHT3rXCrVodtpRglpnttQfLTMRviCqmWOi3AKhRhiTnAHb/scWCX1839iIJZeT3xYW7CugwZKxZYgSoTeXCCNil+k2RKBC/0GYXNvTgMfvbD7oZRMyR7Wh7W9XLLCYzHSW7WBWVr8v6UvX9uwlwHj8oyOV+VIvJlnFvagzrQrIHNx12G2DBvA7QSN5wzA786M6c2Qn8n5BYBVuDjQ/S+OAgUTh2s7sJ3zN5zSW17a/0HxVScALi4W7M0bn162XRYtE0fugbCvBxweJqYzbN2vA0qu0meX/JZqZnur+8akkPUGcQh09PwfBkN6CgUB7eZHUkCQJ0kVSf/IjVD04VO6q7wpXlP/S8Uo0Yu2bVy2uIr8wAfchAYYZ411fkchJS8ouFdO7u93rFMXuuZmLfkKPhm19E2xCvBwm2ej9gy8AADuSTWiXMKA/cG3AOJojWNVM1Mwh65uv8CLnlmEgro5uQU87Qq4xlCZNznWRqe/cJkdC7jWNqHDYwyfIMvyMALkLmQckg9uIJv+MqSJfznYvtjbO5/jhrDJxepGWEBwU/oiLP0YyYXrBdb6cJ30RCjRR4nuK3P4y3vEZlol1n00YEIjokycLO7qfxak8eBT8MbN3YLl9TxAecIQtZTUQwUokyIUHgEGD1BTZrQk9X2NjYJn0Vg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(23010399003)(61400799027)(36860700016)(376014)(82310400026)(18002099003)(22082099003)(16102099003)(10067099003)(261022075727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261102130727099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006)(5023799004);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	o1arglCMsY0VndVNth9HmMsNtBi0w0lBPS/S7W0Is2rAyIeXk5MaZXFhk0zpaTUqkH5wBfFqAWuZUiFKD7ZswM04voM27pwsXrwtOqsz4mrgI0YHfdD9ts0CCAWbRyP9vcgEkvAliyNV5O1QWljbG914DLvHVA6Jt3Ju2KnDITkYbI+BT5NNUcc+HsYmFL8+y0NLAIfmPobSoMX0XSWJWLtu8gu8sQGomlmFoCzAyi+UvY8FK8q5gHWjCPvUx3N9n1VYHKvV4CbbVj8AagT1u+vACITfyzKZByIejOAX6MSdcocwqI720ecnSNEgXMcAmY3PWw+o5/w542PHQ3odYq1ml5H0EjmjBRLIgc0FkKSRjSc4dKOA9F/yj8JKjr6pWVb6+L8b4vBJRv5mHrQ/dIyT4eWpzpiJCXFqV7HgoPBd729Y01GYc7hayvOWsRp0
X-Exchange-RoutingPolicyChecked:
	hx+Ih4MdHThY1YWMhPtQKO2WpxcijQIFcpVxN7/7jpgYw+hoCzAAuE4atZcroX2Oz79QcENisCSmFiFMfW8hKjAbIBfpsfK3kQIOzrbJB76latQcSEU7Xwqi6EvRgeIXBVaM/9Jk9Xe1IMTApOgsLfvpn1QALc9DzCC/CFCExzNZR8DN+zsSE12coJRqzLc4/As8gaHiO8FYRchEphQxaRXoM95MVHERSivRvcR6tlXsCkaDz27DOGrnhE8t5qyeKpVVD4+6y9ISrNKEukZB4NbQKNqH1A6oDl0O1tz1InJ3HvGbCCkOyAoIDUdCoEeamXNImHpvuWHP+eTGJtW28g==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:14:30.3549
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fec54482-3b7e-493d-237f-08df5a05b750
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-SJ1PEPF000037AE.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR19MB6980
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX6V/RcsiwYRj/
 Rot9IXG+6TGuwLjxwH9LNFoJgNbJJPaUW4LYNuuHHkkbiFUF+CpsZimPIZaj4QOPPUveNLkS8Nf
 LV/wGgaLN9DpXu3UFXvWw9kUxDyXgjlyvbHWrNk9Tl5B+L9bcaDLHUym8Hxf50wj0xE21YcT3Ar
 egU38RBj6G1r7kRBYu1mWoAPr/7h6Hoh4c9d8aoZ5xi3vMQjJ9ZyYU+zcvp9mHeJMBMBsm1ITnX
 Wr1tjULgLv5FfZscE1vP5bFPijjNXwiW/p7v6BcrtS4AiwTcdQMxHWvrIHC1YjB7eoi1FDzQJBr
 TmkSZNr+lAp2Xx8Uu1gX0bEgE4HbFXGY5a6//nfXa1hH/7i3k53HonYh0ddrenTGnCyrVPZNN1R
 qP73sZvro2Xb5CfIAwRpz8QA0dtmZ72U4xuhrKh43j22Os/i/8Jn/d2GMM1dKlJJ8YSHBSn60aH
 iHhgcl7M0cv05gEi1dw==
X-Proofpoint-ORIG-GUID: t-3lwJHDpRcMxAddFlTvoKg7GvOpjUyE
X-Proofpoint-GUID: t-3lwJHDpRcMxAddFlTvoKg7GvOpjUyE
X-Authority-Analysis: v=2.4 cv=VsO2kO2n c=1 sm=1 tr=0 ts=6b202473 cx=c_pps
 a=nQOnRft24rXfzDxjd47CJg==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=VwQbUJbxAAAA:8 a=w1d2syhTAAAA:8 a=noqin0P7k5HyKN36y2IA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX3w590IkIIZd/
 Bxd5PGNldVMmpGkgs5irXD/n0kIa9gXNE6HIlh04IlD24az/j3ngJIE2m66VR2JzEd/jTR7mQR2
 n27++ZYTFGzbk8f7NBFV/ACOhXAwYqs=
X-Proofpoint-Spam-Reason: safe

On 14/12/2026 5:00 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] soundwire: sdw_extract_slave_id() needlessly exported
>    out-of-line
> - [Low] soundwire: out-of-line sdw_debug_log_slave_*() break per-caller
>    dev_dbg()
> --
> 
> commit fa5966ee32c7aefc697e19b723fdd45d850a0108
> Author: Richard Fitzgerald <rf@opensource.cirrus.com>
> 
> soundwire: Remove bus argument from sdw_extract_slave_id()
> 
> This commit removes the struct sdw_bus * parameter from
> sdw_extract_slave_id() and splits its dev_dbg() calls into two new
> exported helpers, sdw_debug_log_slave_addr() and
> sdw_debug_log_slave_id().
> 
>> diff --git a/drivers/soundwire/bus.c b/drivers/soundwire/bus.c
>> index 15c66effbf4f4..267a57e9969a6 100644
>> --- a/drivers/soundwire/bus.c
>> +++ b/drivers/soundwire/bus.c
>> @@ -794,22 +794,29 @@ static int sdw_assign_device_num(struct sdw_slave *slave)
>>   	return 0;
>>   }
>>   
>> -void sdw_extract_slave_id(struct sdw_bus *bus,
>> -			  u64 addr, struct sdw_slave_id *id)
>> +void sdw_extract_slave_id(u64 addr, struct sdw_slave_id *id)
>>   {
>> -	dev_dbg(bus->dev, "SDW Slave Addr: %llx\n", addr);
>> -
>>   	id->sdw_version = SDW_VERSION(addr);
>>   	id->unique_id = SDW_UNIQUE_ID(addr);
>>   	id->mfg_id = SDW_MFG_ID(addr);
>>   	id->part_id = SDW_PART_ID(addr);
>>   	id->class_id = SDW_CLASS_ID(addr);
>> +}
>> +EXPORT_SYMBOL(sdw_extract_slave_id);
> 
> [Severity: Low]
> Could sdw_extract_slave_id() be an unconditional static inline in
> include/linux/soundwire/sdw.h instead of an exported function?
> 
> Now that the dev_dbg() calls are gone, it only runs five FIELD_GET()
> macros on types already defined unconditionally in sdw.h.  Making it
> static inline avoids the EXPORT_SYMBOL and removes the !CONFIG_SOUNDWIRE
> stub dilemma altogether.
> 
> Keeping it out-of-line also means a built-in caller guarding it with
> IS_ENABLED(CONFIG_SOUNDWIRE) will fail to link when CONFIG_SOUNDWIRE=m,
> since CONFIG_SOUNDWIRE is a tristate.
> 
>> +
>> +void sdw_debug_log_slave_addr(struct device *dev, u64 addr)
>> +{
>> +	dev_dbg(dev, "SDW Slave Addr: %llx\n", addr);
>> +}
>> +EXPORT_SYMBOL(sdw_debug_log_slave_addr);
>>   
>> -	dev_dbg(bus->dev,
>> +void sdw_debug_log_slave_id(struct device *dev, const struct sdw_slave_id *id)
>> +{
>> +	dev_dbg(dev,
>>   		"SDW Slave class_id 0x%02x, mfg_id 0x%04x, part_id 0x%04x, unique_id 0x%x, version 0x%x\n",
>>   		id->class_id, id->mfg_id, id->part_id, id->unique_id, id->sdw_version);
>>   }
>> -EXPORT_SYMBOL(sdw_extract_slave_id);
>> +EXPORT_SYMBOL(sdw_debug_log_slave_id);
> 
> [Severity: Low]
> Does putting dev_dbg() inside bus.c break per-caller debug filtering for
> sdw_debug_log_slave_addr() and sdw_debug_log_slave_id()?
> 
> With CONFIG_DYNAMIC_DEBUG, metadata such as module, file, and function is
> bound to soundwire_bus and bus.c instead of callers like soundwire_qcom,
> so enabling dynamic debug on a caller has no effect.  Without it,
> defining DEBUG in a caller's source file also does nothing.
> 
> In addition, sdw.h guards the prototypes and stubs with
> IS_ENABLED(CONFIG_SOUNDWIRE), so a built-in caller fails to link when
> CONFIG_SOUNDWIRE=m.  Making both unconditional static inline helpers (or
> macros) in sdw.h drops the exports and stubs and fixes per-caller logging.
> 
Claude disagrees with this:

This isn't a real problem in this patch, so you can dismiss it. What 
Gemini says is true of IS_ENABLED() in general, but this is the normal 
kernel convention and no caller in this commit can trigger the failure.

Why it doesn't apply

1. Every API in that block works the same way. sdw_read(), sdw_write(), 
sdw_update(), sdw_stream_add_slave() and the rest of that block in sdw.h 
behave identically. The header provides stubs only for SOUNDWIRE=n. 
Kconfig is responsible for stopping a built-in caller from using a 
modular SoundWire, by depends on SOUNDWIRE or depends on SOUNDWIRE || 
!SOUNDWIRE.
    • Documentation/kbuild/kconfig-language.rst ("Optional 
dependencies") describes exactly this model: "The BAR module must 
provide all the stubs for !BAR case."
    • Existing users in sound/ follow it: 36 use depends on SOUNDWIRE 
and 7 use depends on SOUNDWIRE || !SOUNDWIRE. My earlier figure of 44 
counted those 7 twice.
2. No caller in this commit can be built in when SOUNDWIRE=m.
    • bus.c and slave.c are part of soundwire-bus.o, the same module 
that defines the functions.
    • qcom.c is built by SOUNDWIRE_QCOM, which sits inside if SOUNDWIRE. 
That limits it to m when SOUNDWIRE=m.
3. Changing the header would be worse. The only alternative there is 
IS_REACHABLE().
    • kconfig-language.rst says it "is generally discouraged, because 
the code will be silently discarded".
    • It would be inconsistent with the rest of the block.
    • It wouldn't solve the problem anyway. Callers of these helpers 
will usually also call sdw_extract_slave_id(), which is declared outside 
the guard with no stub, so they need the Kconfig dependency regardless.
