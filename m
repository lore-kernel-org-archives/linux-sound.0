Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796728310;
	b=a63RIHhMPpztaIAlelwaMOaUidtvuQHcFMKZiQQDSQFT1YTFz0N17OXGYOZmpJ9hDY+n
	 J7mGIZCCItXPiBxNe8G8NDA4pMGjJXkkx8P9y9KyQfBmIbFSn71osAT2Z9Cv9DpK4vFDc
	 GTZwtjzpiMvfToNMEDATsyAXnoc0+RwC+VFJT52mn9D7SviqlCgoLDz7qta8EdCNiw7r7
	 pKN8avK1hzOiM7tEnaZC1kUu+Y8SbLHeRKiWFvBX8YlsuV5SCgjLfwJjHSmuJtC8/0BPe
	 Szq7ZoG8uNmfHpvku4E/crIk9kH9wZ2NcUMMACnB5Dp1GfquY8rm2sQPVUthZH5KbuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728310;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=na9vj5YEj/QdU5UJg+nofvS9SU0dTvc1sBr2wwxpnnQ=;
	b=F9PHSr8b8JkZx031eZFo/D0kcntdzL5VTiA7sPL7UuABYeK/UvXFmvhLAfAq49Bp3JRP
	 zM7OGtZMwMVeNpOGZtVhQhGyfk7BEmMxrB3oJ0eEmkh/zwnUUFg+BcX0zJLmD4QTLIT6D
	 XoWQrJQziuT4io81pmyPH03GEiCx+xcaFNLoD5bLtZpWNiEG6HETwXlnxVZemtbaJoPaH
	 uXdYYlJOBJwS9RnmHLklO4Mwyzg4gDRy3j1FiceyBBZNP3h4rJWFGxoN1AhZQlDhaPAJu
	 eS8299vXQ+15O+6L8iHxWdXga7xlIoWCuRyCXaAPyzP18S+RXaGYyrnHeboT8mzClqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=CeFJec8+;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=rNDiClNT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CEFD606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 11:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CEFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=CeFJec8+;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=rNDiClNT
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8B6uNh2577188;
	Tue, 8 Dec 2026 05:11:22 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=na9vj5YEj/QdU5UJg+
	nofvS9SU0dTvc1sBr2wwxpnnQ=; b=CeFJec8+wYwNoemxC+KzLWYFTGQvFxn8a5
	5PCUU7dxGqNikE5GbdhmY+zTXD0sh1odVBTgkxxs/C6ESNca+UYWv1dMaxd8ky2E
	nMOu6YjTrJU9AeME9bOSNJ39AMC99rvSqDMIJXROLByapM6vLwXbzS4ckjZFGSQ9
	q+FrnxqkUk20XO7F08WbuIAjtNvblpNGw0c/SJ3jYQYWt0sedt51E5JVwasHGL86
	jMgrDUSIyx5g6e9dunHIgLigU3xIW4QjMf0Y4HC5IXmTUQ7Rbwnls69OVNN7Uq9M
	+XL5O5N8MriZdgs+YjGQEHKdMF37QXTdkGkTGrYecxIdzVDa1ZZA==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11021112.outbound.protection.outlook.com [52.101.57.112])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jcfx1v77h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 05:11:21 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GYeulKXwrkVO3cnxkGyLLf3b8ic67kdieQh7wRNQJ+GxNKKn8JudRC8SoagriHEjZXuD585kf6clPMDfY1iy2UKFDk+QgjXB8oAX5N9P9jArROJm4MFzm1THqcb9LIdofTuO+M5tBmUkuf/zdwvnQ3BbOYcO4rkjzitEe4CG3Yn8QE3IQy5OnrYNcFXz4IRWVhwOEXsr77oucTKVcOvc5qmiTi3SFTaqZQ1cLDbMhK2Ac6XyUb5a5rikQ+n6K7d5BCO8aEV0ynVfrSgLx0lU5dU1gS2U/S8KmoJSUV/eHcVTXzOOhKNgRT/MCBB82FwXAox211ywL0p3RR498/193Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=na9vj5YEj/QdU5UJg+nofvS9SU0dTvc1sBr2wwxpnnQ=;
 b=QZecDJh8t+xFsvdFuJphdutdVelFq00mvtqv7rltvwdLHDQLPQt5K0yvGtnF7gBfBbW2DisTCgbpu7amrQHULgC0IDYc8Lqn4dt04iUJGfSvZLFZEVSfyzTN1OJ1x4xoilG3WuvU2R3SmITCSSOX9/0QS73DJyJ/e6foG5CRfXj5JGTgF84MW2tmaOkknPzRH2x5nRVPB/7ceokS7+d6l/JpOd9fFfXID1lSDETAXcSBtmLtcwkEu+qXAJNts0HWupEQ6krWvelHTdS6wY8GOHkaEdTIOIo2l5eEUSUXfLaB5mgr8LE0vbOBqOux2l8YNFfMdtnKZr4kBlAwfskFyA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=na9vj5YEj/QdU5UJg+nofvS9SU0dTvc1sBr2wwxpnnQ=;
 b=rNDiClNT1Rx8gfNgDbePzuKZQf3BTSNZxd3gAhB/e7QcCKYdZNs7C42ZnLBLqCXPOZqqVXj4b6G1TBgjXKpkZIVJ+p/cih8oWnWImxD1O+6RgTu2/LL8maFuiqdMrUSKUho3FIBixhV9e+0gYcc6iFi85RfjfmfSfUOH5Bxc1z4=
Received: from CH8P221CA0027.NAMP221.PROD.OUTLOOK.COM (2603:10b6:610:25c::21)
 by MN2PR19MB3952.namprd19.prod.outlook.com (2603:10b6:208:1f0::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 8 Dec 2026
 11:11:17 +0000
Received: from CH2PEPF00016D47.namprd02.prod.outlook.com
 (2603:10b6:610:25c:cafe::7a) by CH8P221CA0027.outlook.office365.com
 (2603:10b6:610:25c::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Tue, 8
 Dec 2026 11:11:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CH2PEPF00016D47.mail.protection.outlook.com (10.167.244.116) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Tue, 8 Dec 2026 11:11:15 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id A6D96406543;
	Tue,  8 Dec 2026 11:11:14 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 8472F820273;
	Tue,  8 Dec 2026 11:11:14 +0000 (UTC)
Date: Tue, 8 Dec 2026 11:11:13 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Rafael Diniz <rafael@riseup.net>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        patches@opensource.cirrus.com, linux-sound@vger.kernel.org
Subject: Re: [PATCH v5] ASoC: wm8731: activate the interface after the
 inputs, before the outputs
Message-ID: <axfl0Y5eKT+M5pml@opensource.cirrus.com>
References: <20261204205446.2564033-1-rafael@riseup.net>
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
In-Reply-To: <20261204205446.2564033-1-rafael@riseup.net>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D47:EE_|MN2PR19MB3952:EE_
X-MS-Office365-Filtering-Correlation-Id: be6a9d50-6375-4b58-1a55-08df551bfa28
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|61400799027|23010399003|376014|56012099006|5023799004|11063799006|261009223027099003|3023799007|16102099003|22082099003|18002099003|10067099003|261102123227099003|261026121527099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	DHnEOhIzu+vuzZgrNIZLBv1ReRW+2W6m3PCy9/YQls1OruJzZ+jp6KU7I3eoFevGZZi+nT0rXqZmOXXajnPtdLTyhfGhzKMF8vDui+NNyBgPtoCyar6mDWpCRZn6mJzU1tzGdB5+OpO8FpLV7391doNMso7LXbqnBkvPNlMinmVKw4q1l/4OE09VQm4MEPGAhd+NTX7q1BPq034cjp9njiwoFY9X6wx7pYObr3Le4D1zLGSaa9v3C3MrQkUZZ6Sk9mAzTUoN9mGK+P1xLUZ+f/eD6BiTiLi+y7cmO0f2hhwQphJOyXhxChVhfIat96WCXDyocV7brfCwC3b61ViGr1ojcqKFb1T4Bxp4rzYdQD57Uwtgsg3yjwWsbKZYqJYQ7xAGQAURgy9a7LBzEtWW1MIyGCAkQdrufJCqsdj+EKb/4xwkzQPZ4eYaSdDc1Cgv7ObiFvZI4Cx9v/VxzcmMrfPvTYwCLqhanYsvfo8Faopfh9lC9mky55G//qKREoiOSWslmSpH8g/mh1HwpdlT0CV7iZ82lxzE/AAc/mirrBuWyTkTHW74tZ/JW8y03vKq/Jy6HPV8vH3pVoJex4B4EMEV30wgO1woXfJFbDO7I9ahBZn1ETJ9UH2t8fw1wcguvR2rFPfiX0iIy3OIx2U4aeaAE3srtAf02UvsIeIlo4Qfkg89mtSjZSlWTmS++jrKPGUYRKLAuKs1mhpV3IuVIg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(61400799027)(23010399003)(376014)(56012099006)(5023799004)(11063799006)(261009223027099003)(3023799007)(16102099003)(22082099003)(18002099003)(10067099003)(261102123227099003)(261026121527099003)(261021121427099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	uEqQc4e0cN4JfdL9U7qcbAmSMFcp1TBcGs7FwkCLriZzvaoeQsSJiOWA0mTfHg/7l1cJPXvFRlcJwzQtBXdc5wflzf99/BsV48JwZscXy3aGv/0kTuSZGuSR+s++bnLtr7vUisqX0bmMtYnU2XdadO+3NSalZO2p4IrB/+OahRkQ3wV4KcxUJ6ZkqyKCSsI1q6LlGgsW2zKqRSKhYowwCBXoIP9P+sJb44r6Q7pvvnF0mmdU2zlcydLOXml2dEOQ5zy2mTXmp9ANm1t+0kLX84rq6IsqM2ek2FdR22DwLlEk6WVJ/eMVLLQiGeSop8rUxNv4RtwTIAVj25h1365E8h9d18JR3CA8Q7RPGMR4CjAHUAqI328xytaxG1kuVOqZaiPCDNv1MinBdhETQiNe6nYJg15/1xcRhnyVgMGP8x7uNKXX//LFElKHlppx26YA
X-Exchange-RoutingPolicyChecked:
	lrBuxwy4LUljXAWKvj2UcOAX/Za4OTWODKi3eRFfuaUs1WVYJGEgtxaemVacb5NSXLBZDXrJ7pEVP2XqlFO/NP5LO/2578mVGPxdVerKxBxIMMfRwyASqeFAFol+ebhySEDCcsR0GcTD8v77XKCe9UUxREvx9BICw+THuG9ngZ2ChpEGZ0TDykgRKoIu8y7EwG08+bjESWMfh35QxCFXR6hYDAYIdg08kQ6ZgS8ODH3gLR9OQoqgZDCGiUVbe+vqifs5T0SEmSFJALr2aTa2EnfmNxwZPZFu5Ks+DuUn/vBiGy/KSDT8XXpJtk889CtJzP/31EddzDBYpkP3Oe4sTQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 11:11:15.6943
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: be6a9d50-6375-4b58-1a55-08df551bfa28
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CH2PEPF00016D47.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR19MB3952
X-Proofpoint-GUID: YM8-0dWVMMNk5rr8Ur7aUWFQ4rHXmLbQ
X-Proofpoint-ORIG-GUID: YM8-0dWVMMNk5rr8Ur7aUWFQ4rHXmLbQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX7feTMD6d42k1
 BdHWNcPtZpamNpmw+kALtXOoas9275zsQGTr5YvwjZXkuPfM3xY/US9keqh3JocLQP9zXihZ/74
 0dsNdgC0rXUxlMORXFBVk4DfQXjny0Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX2pkQmIgPrYzV
 frlq0g+MehxApH87UGdApV18eQtEGabdgYVQxrCuQsYvvdZfMFe/64UyMdThkiG6+i9fdZOPUot
 VfL1XPNT50el7feR0iTWornuc7YiSGzM6/u06y1OYtnEbsXFKUpXeTP1ykPTbmsLg3dJC9aLk60
 kvIxYuPtVRsMBnIDgkgHJMpT7zOd1Wk8kDRMoZxw5aLJdeTsxf5lgvt2oSUgIUXMKPr0V3u0ZRg
 KE7c1XQDv+ZZ3mx4hbLRIpgK6I3yj9b5l16yZwdaSJCxsY5ucqpWI0oHD+0JNwOH1a8nG1C4mLf
 FQBebChysNNWOCyKe+TeOEuiYvOzg0E6wdFDFBlAxpNa/rYjbVnOkw1RwpTWvwY+la3TFeS9CuP
 mRSIr6TjcUDkJpmwHkOIgZ/3LF3WihcesfKJoDVszEezR4kHTyC6IYNoow/rRauTsuuRrfrC3HA
 cSTXS3XSB86G3l8aaNw==
X-Authority-Analysis: v=2.4 cv=CeCdd7rl c=1 sm=1 tr=0 ts=6b17e5d9 cx=c_pps
 a=Tfh5kxD+BHZRkXOJdNqs0Q==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=lOz0Y64hiVJMq97dw1MA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Fri, Dec 04, 2026 at 08:54:45PM +0000, Rafael Diniz wrote:
> +#define WM8731_PWR_CONVERTERS	(WM8731_PWR_ADCPD | WM8731_PWR_DACPD)
> +
> +static void wm8731_activate(struct snd_soc_component *component)
> +{
> +	snd_soc_component_update_bits(component, WM8731_ACTIVE,
> +				      WM8731_ACTIVE_ACTIVE,
> +				      WM8731_ACTIVE_ACTIVE);
> +}
> +
> +static int wm8731_converters_event(struct snd_soc_dapm_widget *w,
> +				   struct snd_kcontrol *kcontrol, int event)
> +{
> +	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
> +
> +	switch (event) {
> +	case SND_SOC_DAPM_PRE_PMU:
> +		snd_soc_component_update_bits(component, WM8731_PWR,
> +					      WM8731_PWR_CONVERTERS, 0);
> +		break;
> +	case SND_SOC_DAPM_PRE_PMD:
> +		snd_soc_component_update_bits(component, WM8731_ACTIVE,
> +					      WM8731_ACTIVE_ACTIVE, 0);
> +		break;
> +	case SND_SOC_DAPM_POST_PMD:
> +		snd_soc_component_update_bits(component, WM8731_PWR,
> +					      WM8731_PWR_CONVERTERS,
> +					      WM8731_PWR_CONVERTERS);
> +		break;
> +	}
> +	return 0;
> +}
> +
> +static int wm8731_adc_event(struct snd_soc_dapm_widget *w,
> +			    struct snd_kcontrol *kcontrol, int event)
> +{
> +	wm8731_activate(snd_soc_dapm_to_component(w->dapm));
> +	return 0;
> +}
> +
> +static int wm8731_dac_event(struct snd_soc_dapm_widget *w,
> +			    struct snd_kcontrol *kcontrol, int event)
> +{
> +	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
> +
> +	/* Otherwise the outputs' own event activates it */
> +	if (!(snd_soc_component_read(component, WM8731_PWR) & WM8731_PWR_OUTPD))
> +		wm8731_activate(component);
> +	return 0;
> +}
> +
> +static int wm8731_outputs_event(struct snd_soc_dapm_widget *w,
> +				struct snd_kcontrol *kcontrol, int event)
> +{
> +	struct snd_soc_component *component = snd_soc_dapm_to_component(w->dapm);
> +
> +	/* Not for the line bypass alone, with the converters down */
> +	if (!(snd_soc_component_read(component, WM8731_PWR) &
> +	      WM8731_PWR_CONVERTERS))
> +		wm8731_activate(component);
> +	return 0;
> +}
> +
>  static const struct snd_soc_dapm_widget wm8731_dapm_widgets[] = {
> -SND_SOC_DAPM_SUPPLY("ACTIVE",WM8731_ACTIVE, 0, 0, NULL, 0),
>  SND_SOC_DAPM_SUPPLY("OSC", WM8731_PWR, 5, 1, NULL, 0),
> -SND_SOC_DAPM_MIXER("Output Mixer", WM8731_PWR, 4, 1,
> +SND_SOC_DAPM_SUPPLY_S("Converters", 1, SND_SOC_NOPM, 0, 0,
> +		      wm8731_converters_event,
> +		      SND_SOC_DAPM_PRE_PMU |
> +		      SND_SOC_DAPM_PRE_PMD | SND_SOC_DAPM_POST_PMD),

We can use on_val/off_val to control the PD bits rather
than needing a callback.

> +SND_SOC_DAPM_MIXER("Output Mixer", SND_SOC_NOPM, 0, 0,
>  	&wm8731_output_mixer_controls[0],
>  	ARRAY_SIZE(wm8731_output_mixer_controls)),
> -SND_SOC_DAPM_DAC("DAC", "HiFi Playback", WM8731_PWR, 3, 1),
> +SND_SOC_DAPM_OUT_DRV_E("Outputs", WM8731_PWR, 4, 1, NULL, 0,
> +		       wm8731_outputs_event, SND_SOC_DAPM_PRE_PMU),
> +SND_SOC_DAPM_DAC_E("DAC", "HiFi Playback", SND_SOC_NOPM, 0, 0,
> +		   wm8731_dac_event, SND_SOC_DAPM_POST_PMU),
>  SND_SOC_DAPM_OUTPUT("LOUT"),
>  SND_SOC_DAPM_OUTPUT("LHPOUT"),
>  SND_SOC_DAPM_OUTPUT("ROUT"),
>  SND_SOC_DAPM_OUTPUT("RHPOUT"),
> -SND_SOC_DAPM_ADC("ADC", "HiFi Capture", WM8731_PWR, 2, 1),
> +SND_SOC_DAPM_ADC_E("ADC", "HiFi Capture", SND_SOC_NOPM, 0, 0,
> +		   wm8731_adc_event, SND_SOC_DAPM_POST_PMU),
>  SND_SOC_DAPM_MUX("Input Mux", SND_SOC_NOPM, 0, 0, &wm8731_input_mux_controls),
>  SND_SOC_DAPM_PGA("Line Input", WM8731_PWR, 0, 1, NULL, 0),
>  SND_SOC_DAPM_MICBIAS("Mic Bias", WM8731_PWR, 1, 1),

The power down sequence still looks a bit weird here

1) ADC widget - no-op
2) Outputs widget - set OUTPD
3) Line Input widget - set LINEINPD
4) DAC widget - no-op
5) Mic Bias widget - set MICPD
6) OSC widget - set OSCPD
7) Converters widget - clear ACTIVE, set ADCPD/DACPD

I was expecting ACTIVE to be cleared right after OUTPD, is there
a reason for this sequence?

The implementation is also quite complex. Would it be simpler to
just have the Outputs widget just handle both OUTPD and ACTIVE,
that would correct the power down whilst not changing the power up
sequence and would remove all the special code on the ADC/DAC.

Thanks,
Charles
