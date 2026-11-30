Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052625;
	b=Wo6QtAivwfeVZYvI2fEZiFb0bWKjUIvmYKQsRFardq7br6IdKUKg02MxtPah6iHuZzd5
	 RP3N+/LJ+CfMaJ9/fhscRxK8H80G9VLN64xnZXtoLPWm1+VXljQi08qrMUFQAChOx6iUp
	 YbiaEaa8J+r7LyqK4Wi4h27p47XCw4BPmHP8AklXhpk1ZiLbbYNJE9he8bHAF1eJZlIPu
	 pAleOohHyD5prOXiKxNH1Q+Kjc+PL0Xi5mrdzLpZClDZZOuEbh6llRC/pzmRbDt7MqtEv
	 6mstdRPvevEqSC+0MIt2Cg1rZyTqgf3g2PFsHJSG+KGKkKL1FhZ2kwR32jG79Yiw09Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052625;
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
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Reason;
	bh=Khnwpoz1Hh9j2tfQyXf6aEZXw/guIXeduv8SnYE3DoI=;
	b=c5Jk7jxJ942672t7Et+b0csk+AVfaj/p59Z3Iq3t8VArlZT0yDRcyeU18SdwY+WuaXcK
	 blbR3feFoHBztEJ6jGLiTM3k0+bsJNuDzr78caQCgZVp1dvImPRmA6RSunDpyYKCGKIyu
	 nyajLnG8u9cQ+hZqJtGH68qLT4986UB9lhokOLivEUWmGPAtt21uMyUshki5irqDy1Z0G
	 GyIlsxs8rm7g8Q6fSz8aOyvxjWsGN/FptJmtVTWluKlGbl9WGk68RdhKfaLq1Q6v+PHsi
	 pgHFUtkQQdHMvc57LlL+fmTgJpJzm2FpDZIuODphnVfNBOK1oX4XYR2Rje+ct7Dz9gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=oX+gQFv6;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Vi10RCF+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E51B606A31C;
	Mon, 30 Nov 2026 15:30:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E51B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=oX+gQFv6;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=Vi10RCF+
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUCYVI73929199;
	Mon, 30 Nov 2026 09:29:46 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=Khnwpoz1Hh9j2tfQyX
	f6aEZXw/guIXeduv8SnYE3DoI=; b=oX+gQFv6IRwgaVt2bavlyp3LEYZcrj+UFT
	RJfKG2RbXHj73kuFV6Yl8r7Ee1liaReCVg0d6RbCFlGABAT1/3Rny2H1j6/PBC9p
	0i3Fnkpu4/OnaOm3WW3/Vkt/fDekhSMaDMg1JK7nOMGEU3VCvYG5Ge3z3u2nGUsM
	QDafznszdVhrpxtPghm1LaTSrkehEmsialLQNNCMw+zHg5yNIbI3am7WHK5LyNWK
	BkCiVcc35VtvWTnFFmn3VO7XGn4G2ATEuzfc1hZOk6zd24VDmiQIrEZl94Li8g8J
	Qf9O/gon7lCUIMObk3/CbdeCHOke5eSmo6NXfi2d26+x5Ri0iazg==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11021108.outbound.protection.outlook.com [40.93.194.108])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4j7v91add0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 09:28:32 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gSgmFdsHIpOxNjVaxJRDccAq7xDs4AMWi5l9dGc73KiCzL1zKlnrqTmrt3A+nYJbWtoCxGIemVcVNytXOXGkSHEXhEuWpME/7yCjCa1b0xnDJTOsVE38M+6N72u2AEy2YPx0VX5GIgzCFuTrbmag7dVN3qVJoDoDqXZu6qjvqdDQt8Rr9ngZ6hsqpkvcNLCuN9m09l8Mgm/6s54erM4RKX3V4L3763xZyESQCswa86pyern7IkQf14bUdQXL4dAPx1jvc2EXdepHNejyM2zKa9EDw5TNn2Uo62dLwEJdyvszj//djCEfHaDUUE56rd0gr5Krna0o+2x87V1iyZNgPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Khnwpoz1Hh9j2tfQyXf6aEZXw/guIXeduv8SnYE3DoI=;
 b=T1XVvl6OojXB1pAtYC1VtG35C7EtIlEJNqxjnYCOgs1BRWucfKoHv3WmXuqBt2bN7Frau/gpVuxRvfkwl+C6wcmuoa61Eq7VO4vatypatBPGsF3WWaMVwfwoiC4E74pB6LGmzGgwKQg6Lq4Z6kg7J2D+RZGfk61TeMWIc7TeWKKgJdlUa4jh3sSFSbPCkFXFXo1fAs6irBSM4fN4iCV3RiQd13/Qqixx4Jq84fkJZmmUlZsVdVcpDsdU3kCyrdJ6qRZ47ToDSvLkN3Uvl0MWNTf0V8NCzZnv+5bb+hHoJAUQcOOUvM7zg9zDTrnhfuzLQCZcHBqhRS5ehqo2SsQEaA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Khnwpoz1Hh9j2tfQyXf6aEZXw/guIXeduv8SnYE3DoI=;
 b=Vi10RCF+0GSFH6eS7o83hBXxikooja6LeCW4eUruTYkbss1eJdMOquEAuuYb/pre7ydcs+D9JmDcpdvfusAcjZM7fJYlDlu1RH01knHjVZa4Im9R6YwYOJX0w+ErocNlsxWjT9mHT5Xu802ARx9a0rXcBjDlG6sDzsaEFTr15to=
Received: from YT4P288CA0004.CANP288.PROD.OUTLOOK.COM (2603:10b6:b01:d4::9) by
 LV2PR19MB5862.namprd19.prod.outlook.com (2603:10b6:408:174::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 15:21:36 +0000
Received: from BL2PEPF000352D1.namprd02.prod.outlook.com
 (2603:10b6:b01:d4:cafe::a8) by YT4P288CA0004.outlook.office365.com
 (2603:10b6:b01:d4::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 15:21:36 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BL2PEPF000352D1.mail.protection.outlook.com (10.167.249.139) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.5
 via Frontend Transport; Mon, 30 Nov 2026 15:21:34 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 2CE04406540;
	Mon, 30 Nov 2026 15:21:33 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 12791822554;
	Mon, 30 Nov 2026 15:21:33 +0000 (UTC)
Date: Mon, 30 Nov 2026 15:21:31 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Cc: Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: SDCA: push port+cluster caps into DAI driver
 properties
Message-ID: <aw2Uew7C7hJe/ULL@opensource.cirrus.com>
References: <20261130121702.321036-1-srinivas.kandagatla@oss.qualcomm.com>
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
In-Reply-To: <20261130121702.321036-1-srinivas.kandagatla@oss.qualcomm.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL2PEPF000352D1:EE_|LV2PR19MB5862:EE_
X-MS-Office365-Filtering-Correlation-Id: b1934da0-4331-4e65-dc00-08df4ef59e79
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|36860700016|23010399003|376014|82310400026|10067099003|56012099006|11063799006|261022105027099003|261026140227099003|261028144727099003|261009223027099003|18002099003|22082099003|16102099003;
X-Microsoft-Antispam-Message-Info:
	a2F1ZCh7YcRwnnJ+rGw7eds1STtHliQDrLvbgGryvCt2oPXMwYOAdz4iscf3djhGm+u2w8erpiU7+nVCfqZ/zn9xaLGRQpa+uXH0UqxgPUdPyziJbKj3FZVc+WDBTBPVat0uaTQ80mGTXUiKTqqTg8K11ZUIVZ8ialJer8cMuUdISdgZgw9ybmYJvfsLlLFpGFDiwCtgRXXTwBY0hi9eGdCphYO8vTt7WN2XeLdviq2/dqYHiEyKd5Ey9EULy48KosRv4sRMsftBHmmHlOfbK8q6QvOLn0YV47vWlVQhbacfoVv3qkPkIy0USQUbPM0YRUhHkYUYGza+56qbc23Vf0P05wqDvZ/ZVmF1poju78YsIwsLd3h2xBCjrb68Wx4KWNShp7RpXOFM8FSLP/TgTWZFzmePVcAsK2YErD557LBDqFGgzLJmMXZTz9I8F4VF91rCVM8nNC6JB5rqMx8lBpwKthcDh8Gk0jm+EfoLuy3YCGBMr8/O72R48jx4zkIuNxBkQu+Lex8Md55UUFe8EZkvbr1W3YNkqRIqXg6lxLBDRjxQeqljnuroEVdzO3n4CsDgMot7RDyD6KvjhYJ3TtxUwr6Tm5L8WGVfo2H/ELu9RoAcw9tP8AnSCh6ZQwRKI+y6lYscl/eUHW+BYTmj1fXr6Bek2wNPQ4lMNBjZ59aH6LEjWIL/TgQwNAj3MoK2KK/Yw3sV3v97kLYJFltEOA==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(61400799027)(36860700016)(23010399003)(376014)(82310400026)(10067099003)(56012099006)(11063799006)(261022105027099003)(261026140227099003)(261028144727099003)(261009223027099003)(18002099003)(22082099003)(16102099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ftNCoCVKrPD0XA2YKfsZFvoqHKJOSvaHtGgUaPTkl10quVLf5Db5Hii3Gm+1V1SYx2/M3A5HnBxxrN8ASS0nB7UQe1Cg1dFBYvoJqVjXfyLNHjp10ZsV7ckxAA7Ix5M4PE+860iD7//iXENie65BYFoOf+jqRRMOluBptRKQDfnCerCgBTMaOxB8C5EIw5WQnzuO3chpCW2CjtmhvHdwLNFbKAqo346dWM55xLmvmJdD1UpJGnM0BFLmg8QlHb/UG4ftX896hwpwEzCvJG6lvN+i376bl8gql64LQ4hsdDyGPq26kVleVtDAEDG/JHbrE3HIgLio6CeKuyj9zeN2GtqolytoMhaSlD2jQrh+IIuofSMgFCzl5sR6sENC3ybfahOc8biJKjZNtqxLEsqDHO1Rc5OZ94ehewfcvviu7qycO4hNRfVJ1hNPRBh3uVgk
X-Exchange-RoutingPolicyChecked:
	G4xyKVQV9F9izm7Ci91ysTTXRQhYKHPki1zQDDcmBqRsAM5NJ68BvEzG9HGfF9I/5yJifwohboSxnnYAJ8osBKKqLVffVm2aA7Zk1JxDdp+FJAJKUSOsKNiVnh6X190yUXk+7TFBEca7H7bE3ifKRP1tYCPwGcJdzNZ/ULH6l+sO092eFX+uuMTXPW2e2aui8Mz27l1U7lEXASBh+zt6+CGPcvLjwG1WFAA6WuSBUttQ/Ez38BOwZlqcA2sTCDDa3cIUCKYjuyI8TJICSMvbg+e4AtgBt8Zjv1t1u9qzPf7rhtI05lAlpRZkP5q1/o1Hc8YO36BY+2dEV6oQo3cahA==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 15:21:34.0579
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: b1934da0-4331-4e65-dc00-08df4ef59e79
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BL2PEPF000352D1.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR19MB5862
X-Authority-Analysis: v=2.4 cv=SvsFe/O0 c=1 sm=1 tr=0 ts=6b0d9620 cx=c_pps
 a=YgMYVnznz+BeudKn4NjRPA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=wmyJTH2-D6io7diTC-YA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: Y3ezDKkT-AVhbw7Hp0MB5u6OnEBhJjnL
X-Proofpoint-ORIG-GUID: Y3ezDKkT-AVhbw7Hp0MB5u6OnEBhJjnL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfXyy89ceG+9haf
 WxQXJJ3sFX2P1T654VYZqlIEqDlvYdvGzNKJatypSTb1o06GyhMehzN9FKbn1YeKINHGDMD1lg0
 km5HtjIa0tXjCmoRBf15LqzWlWDfxeU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfXwyGi6ohCTFE8
 +D4WEMPKg9Lo91JclZe/z6EvLJgY9fgvRJ1lrmL7/Qhq2XiX7M9I9rb7jBaUw0lg6IUpvnqP1Py
 mP3sMLhHqWYL+DWHYZDhwwT3Xa2pt9rv1luy4bDOb8iwU/fIm1jn1ZpHcdZj+mSTOmYCJEIx+wW
 InVA5J5DyUMSc0mq3TZo5XqCGEcMZ/3CqYm/7vhvvLvjr4+sB3kcsepSyXlkMfyrDSJIjk8OdBj
 D8OPegIzR5ClLVEPztckyn7mXnijANmmx+uDqvcT6yGohWdR1inO2HIz/16XcKRGHkv0QFjH5mR
 SDSkbvzWPI/X9vVL6Lk1g+TXS8FeT8db7bUHQaI6G3DCllre/7BOjxMglgfcfsrPqaNI+gYKRZq
 pzYd55eNR1HtGZ8iE2wrc8+D2nauX9qaIXNU09FDqKtx1KNyF8ktcsF6UrEt1lT9LIpsOtSbxoX
 87hROIQK3l0whb2cckA==
X-Proofpoint-Spam-Reason: safe

On Mon, Nov 30, 2026 at 12:17:02PM +0000, Srinivas Kandagatla wrote:
> @@ -441,6 +428,11 @@ static int class_function_probe(struct auxiliary_device *auxdev,
>  	if (ret)
>  		goto err_pm;
>  
> +	ret = sdca_asoc_narrow_dai_caps(dev, core->sdw, drv->regmap,
> +					drv->function, dais, num_dais);
> +	if (ret)
> +		goto err_pm;
> +

Hmm... I think there is a bit of a problem here, I might have
missed in my initial look. We can't really assume that the
port assigned is fixed and available at probe.

Thanks,
Charles
