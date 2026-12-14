Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797249573;
	b=kgotz0r+Uhxobwd1jV6wu9BkdyuD6GbMX073QU/yETj5D72xDFMN8YRxQdtF5+CR21ao
	 ZVxTRysGOkP70onKEFAa+nui9LWjCZBXeZiVEHpnUzP4WRCjwBFFYW5wshQ2Iwk47D8gG
	 PkhB072epzf7EWf5MH7rfjO7aWb9fAWb8jyQ4FAmyCLKdVDsdS41eXISLpjU5PT7xFoHQ
	 aqytvm3dOC102K5+qCSS3U7armo4lbOdhHSoxedlH8w6Gx3q2tPcTRkGm6r4Nlw70ZmLR
	 tzfS6lemoHycutEXsDuUk13Mhzl17m/3qFieI3jJJgxXPFFlb5YWcENxgdAl6JXpzXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:Content-Type:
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=Ocu6jmU3Ul50RhYlKcr87QF8FHoqpLDuNp0P/Z5QRz4=;
	b=IjylmlADVocIUpoaQdWy4/+gOE5hdm7NmUTSd65A8PFP+8lYJI2lAAHqjstCNWLPQNVM
	 ko+uiGUXllpbHSqcgAqt+YPSnd8+2mPSbG55eg1sVwpvtPSd5HsgocdR6CjuyzwXazMwP
	 jOOig2yRAP6sI8VzPhGMp4JUOBnmIuo5DKYVgwWce8eZimVUs3JlYYI5Smzm60osX9gVP
	 Piu2LOlzPSqR9d/tdzAUSZd7+RRA9o2/+pDlPzDTxFxxHC5WDpDJLUvEuR38wiLJRjgrl
	 QhmLunCjDo7pGnqmEewhh0hWZExSS5Cuz3S329de7EGDV04i16b2gNg2ph0id2vvkkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=HwThwsjl;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=E84FziC6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D614606A32F;
	Mon, 14 Dec 2026 11:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D614606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=HwThwsjl;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=E84FziC6
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBuloa679321;
	Mon, 14 Dec 2026 05:59:30 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=Ocu6jmU3Ul50RhYlKcr87QF8FHoqpLDuNp0P/Z5QRz4=; b=
	HwThwsjldAtmdcIKDLrQcjhbBVpQa8oIyPm9KGQgmLT2fRok5PNyy/E3+EpKRhIB
	e9rO3zIDm0OI1MHWOigXSkudoxKY6z+oDPwwZ2coMT4HoZKRM2YEZdjwuN4uTR7g
	9dzMbyLSdnr/A+2SHpf1mHnAf0t5hww6sgPGVHHGYKjrep+MS9iOsQIBavlLUqkX
	llnAevZf1wrOJBHe4JeZtsmkS5GeJpkh8y84TFhzTog2iQPPLtZSSX1vS9hJH8XH
	pJ/CCuzXc4/EhF/89vi7s2HfX8iAgkUSjQ+eG2qNc+MVKv+Cb9Q7vutvRyjYk6nD
	GoFbo1/qm3j/ukxOxlpGjA==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023086.outbound.protection.outlook.com [40.93.196.86])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jhn5j1auf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 05:59:29 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eCF93Y8pKkVBDbUM7+Mp2joW7YpDE3Eya5lhm3a/VnTf/ylAKGIJ97w9PXKx9kkwQ1KBvQNsVEqgIo6Y2Fnyt/a4+9mnkxCu25Sk89WP7aT4kJOFuZGqNO5vtUeKLYjJIj9B8qD69PYvzohDtjE8Woqn6dAKqIjcb5XiwnTz60diJjsRqSI2DChbnqAQAEIsMDy0fYf7iElbby9URL7AlduXgDCNjtMVjUu72/ukgLKgUvcF3IobcIR/HQbKNaKQXciuokAYsE17Q4dbJ/YenIAPi5A+zZA5/2qH0RfNuY/5h20WMLAim0zTHPkAhywX5MoheG9K+HLx4qCu2B8nDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ocu6jmU3Ul50RhYlKcr87QF8FHoqpLDuNp0P/Z5QRz4=;
 b=GQj7183xKRRPeBRE/6jKGX3g8e12NRh07xhHECwL5PDhwF7ex5fX3wxffQ+Nq7k3oe7IzInbNV7KjVO+w0EE5SSkKm1xh/zGdgcCES6Z+xAtPzniRQgscEdzKtiGuNQZ6lrFMEhIwuPMpFIuUy1Oj3wXBH/fPe10R9pfOoh0QS08NU3iwzeZaFb1FansHzyuqoH3h6I1RNddEmKgmIQ1+hxNAOFi9rrNxyqfm9cGQqwhCVbZzjFaxpORW/POOtHE9djxyhULvICOph/z8Hu7/d497fD5pUmwKoGIqqNoiyCElPySrQ41IdxxTnnkoeDlg/MQ64KUaRBJ9FwzxXS1+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Ocu6jmU3Ul50RhYlKcr87QF8FHoqpLDuNp0P/Z5QRz4=;
 b=E84FziC6WHCLjIyKCUfbOP4RYPJgz+nrydFV78CEKrFC9OuksbsaqzwoTHyLGOWAxh3uKu/YkXFtbLUnoWYAmxutIMK9XSbW866IrFusAFylVYN7/BLkyA6fz+qm8DwMQ8L1HOksOV591i09m5pbJ0g4fgc5qDQuD/OljHs1cTs=
Received: from PH8PR05CA0011.namprd05.prod.outlook.com (2603:10b6:510:2cc::28)
 by SA1PR19MB7160.namprd19.prod.outlook.com (2603:10b6:806:2b7::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 11:55:22 +0000
Received: from CY7PEPF000000E8.namprd04.prod.outlook.com
 (2603:10b6:510:2cc:cafe::64) by PH8PR05CA0011.outlook.office365.com
 (2603:10b6:510:2cc::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.2 via Frontend Transport; Mon, 14
 Dec 2026 11:55:21 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CY7PEPF000000E8.mail.protection.outlook.com (10.167.247.164) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 14 Dec 2026 11:55:20 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 1E738406557;
	Mon, 14 Dec 2026 11:55:19 +0000 (UTC)
Received: from ediswws06.ad.cirrus.com (ediswws06.ad.cirrus.com [198.90.208.12])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 0DBDF820273;
	Mon, 14 Dec 2026 11:55:19 +0000 (UTC)
From: Richard Fitzgerald <rf@opensource.cirrus.com>
To: broonie@kernel.org
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: [PATCH 2/5] ASoC: cs35l56: Use snd_sdw_params_to_config()
Date: Mon, 14 Dec 2026 11:55:15 +0000
Message-ID: <20261214115518.175744-3-rf@opensource.cirrus.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214115518.175744-1-rf@opensource.cirrus.com>
References: <20261214115518.175744-1-rf@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: CY7PEPF000000E8:EE_|SA1PR19MB7160:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 7b0f83fd-cf21-4290-26f6-08df59d92135
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|61400799027|23010399003|376014|56012099006|11063799006|6133799003|22082099003|16102099003|18002099003|261102123227099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	6BLBWv76tnGOhbvfwHwHYcFRS8Fkl98pBuRqscGF6IpBCd4LZrf+6jdHOs3IPISrNf6mO1ZF81BtbEflf2p3yDfp7ufot8Gm43XnV/LVGgXTkTELGnmjfPUAO29Yf7Wv9e9kZ8mKXFLHKd7gATsuIBWM8Y198zFSZIFDGUXl1vd8hKY2BUdID4YNoSqYC2zJ9/Nt/aFsx0C2f9lJuW30mhidzNcxk4N6ySLQv1INiVFqX7ADVvC/BIR+xkRpBbu/g2aryIwt5vnhFjJdbu7ta6s0RZQoICHSLmGIPzn+GSxHDyzLgJ0trCazigLpe3sDkWq1/smVMi6sOahWcfII8ID4ffFe7YJPGM0Veapm7vD5jfHvsFcSkWy+Tnd4n5oPVaMj/QtqdY0zZ0aj/WgYU8XhbOkGFN0ANHDXBtz0AUkxEUhfqifB0tUz2gPuKvcc0hre6sBDzQAwcJnret4c4vWx2QLi0FvYmUsaHRTBfFuF8gj5F7hP3/DATZ787heGU0RnRFBQy/WJp/yAQQqdnGH77MjLswTU9EShZUnmB4e5FKSsr7x4mnp5F7paWe50Hyh9txGNrawPUqEEidPSP8UhTXCWh6gAGjLVIC3QkNdd1pSorO2NMU2Bm0fvAiHDuec9kutr8x4tRbK23vKCfVjL6kVCqaCEPawb8zzWXOmP4nW3xw/SAeTLPCM9d1do
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(61400799027)(23010399003)(376014)(56012099006)(11063799006)(6133799003)(22082099003)(16102099003)(18002099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FZjif4WW81TCgI/p+bDvPQYT1CmZXoAKtj/75VFC1THMCb8z7v+y88Y+nsq7MD/jxt+8uouhbjeaVY08H+WtA/6PtIgTMTZCiHWWhQAHh0zf6HyU5kZR+cP6xKZGwnjtRiwthIE6eYgfGlM3GnSZQnxg551VPTapDXgGXEsGTUki2H+GU7xuudUVpQfYl2xm0xIPET63SN51B7Z4Hea3pT8V8m0kNvuno60pOgswxidYL7Wg1pwUrkoOfqHJPHxXuQ6nRsENUFMzdDAkeHoVIivJHa0O749ofzDq/SqXxhRfL69s/doxFz/y+0ibPvXqIh9lSf7lSRZdentDxqZYE5q0Xe1rMhLE4w/0vp0ni83UH4IDI/fNIjdDLAYeY5PSilUf8HMjR1slO8g8yT3ZGlldiiVVJu7bOoq0HrPVZuDS54xW7q9axUk6xyZgsip3
X-Exchange-RoutingPolicyChecked:
	DeQP3DcvBU4ZYytySIpN6sV6wicjkMCj8cNLLENWX3G/TeFDZLRkkct90MwFVfkHQ3mk9Epo2N+INaDrsy06/60zM/A8wcSquZB4C5wI5RlpHAQ0w2topxFzPrQeZVPt4e7CUNcDMiPzUv4sWpSaYUHimxSdMXHNR2TtmxdLZ63Eil65WIT/OsS23sEnDir40t+nIK+LP88c74iKVpg8upTzCjtNUyteKKsbIY5wgw9FMAdSx3U3Wj+mGR/iRF0WCM68D490XNR65PvXFBw30FOk+B1ekW49GUZc0XbzzY5Rm9iH4Hleo+fr5Wsy80EKGev89QmjljsnXz+lF1ru2Q==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:55:20.6983
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b0f83fd-cf21-4290-26f6-08df59d92135
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CY7PEPF000000E8.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR19MB7160
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX0M0KhNs9FeFJ
 T7Qvre6udPeJjmx1bdJKruOWRycxSG0wVd/hcjW9At/94f3lPS515NbNlMPZs4wPYfJb5ek/BVK
 RIqBOng7krE2+kmGw0rHY7Wex//tVAc=
X-Authority-Analysis: v=2.4 cv=eYmo7LEH c=1 sm=1 tr=0 ts=6b1fda21 cx=c_pps
 a=0ygdBYYpfQySzMJeDTx3GQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=zgDBoT7YB8NkSHlvUoMA:9
X-Proofpoint-GUID: ACYfonBA3By7ABrMe0fXozwR9SUzwV50
X-Proofpoint-ORIG-GUID: ACYfonBA3By7ABrMe0fXozwR9SUzwV50
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NyBTYWx0ZWRfX6IlKv0Ea7iGz
 NCuse5qgT0uhLZJ+6Nu4+92VpLxos1HZQfyN+TSXqmpjUCCPuRvKGnvAJd/mVl+FJoC2w0sKfIe
 /wvjjFbz+YzvygetWcMeI2ie2XE6SXUhpJsFYQo4JjMvkYDmy0yFubdHwuWQHU6nbvKwQGCRoeZ
 AEHMVKD6VizXCiul2I4FU9Owa2XunvNXUX8Oiu99tqQW5jJx15gNWE4ldB6mtPbjbX82o8aRs6q
 M/lLzHI7kqyE6WzWbu/37ZiCk5xXicv+gpt03FBf/IjV+0kpV4RIDw0Q7Iyz9G5bmcKZB5ue3Fq
 u2BjfOewNzHhbnvrKRsP1QMe1vTFRBmtMMTnzEOlh3UpwFDEjWjQwlvba3SFhRIFhG//mZpfVd9
 74dfvHSWu9ITiX7gjlxNIrjv137hryHa0tDcHqPEWLR/08UPN6ahk1oRzWcxHwn0PG0jHdC/nzg
 HHZe8bnpCB4H/eHMKdg==
X-Proofpoint-Spam-Reason: safe

Use snd_sdw_params_to_config() in cs35l56_sdw_dai_hw_params() to
populate the sdw_stream_config and sdw_port_config structs. Also
simplify the zero-initialization of the structs to empty brace
initialization instead of explicit memset().

Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
---
 sound/soc/codecs/cs35l56.c | 20 +++++---------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/sound/soc/codecs/cs35l56.c b/sound/soc/codecs/cs35l56.c
index 086d0bd8d1b9..be86255fc15a 100644
--- a/sound/soc/codecs/cs35l56.c
+++ b/sound/soc/codecs/cs35l56.c
@@ -666,8 +666,8 @@ static int cs35l56_sdw_dai_hw_params(struct snd_pcm_substream *substream,
 {
 	struct cs35l56_private *cs35l56 = snd_soc_component_get_drvdata(dai->component);
 	struct sdw_stream_runtime *sdw_stream = snd_soc_dai_get_dma_data(dai, substream);
-	struct sdw_stream_config sconfig;
-	struct sdw_port_config pconfig;
+	struct sdw_stream_config sconfig = { };
+	struct sdw_port_config pconfig = { };
 	int ret;
 
 	dev_dbg(cs35l56->base.dev, "%s: rate %d\n", __func__, params_rate(params));
@@ -678,22 +678,12 @@ static int cs35l56_sdw_dai_hw_params(struct snd_pcm_substream *substream,
 	if (!sdw_stream)
 		return -EINVAL;
 
-	memset(&sconfig, 0, sizeof(sconfig));
-	memset(&pconfig, 0, sizeof(pconfig));
+	snd_sdw_params_to_config(substream, params, &sconfig, &pconfig);
 
-	sconfig.frame_rate = params_rate(params);
-	sconfig.bps = snd_pcm_format_width(params_format(params));
-
-	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
-		sconfig.direction = SDW_DATA_DIR_RX;
+	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
 		pconfig.num = CS35L56_SDW1_PLAYBACK_PORT;
-	} else {
-		sconfig.direction = SDW_DATA_DIR_TX;
+	else
 		pconfig.num = CS35L56_SDW1_CAPTURE_PORT;
-	}
-
-	sconfig.ch_count = params_channels(params);
-	pconfig.ch_mask = GENMASK(sconfig.ch_count - 1, 0);
 
 	ret = sdw_stream_add_slave(cs35l56->sdw_peripheral, &sconfig, &pconfig,
 				   1, sdw_stream);
-- 
2.47.3

