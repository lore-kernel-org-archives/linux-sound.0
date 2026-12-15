Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797350572;
	b=InfU3lrQxKwUbR5hSOlQCs9ex04W9U+Y7dFzFizONz9YzdCka9cT/eW+PJP2tND7oZxv
	 52AmNTlED5nkykPlcT/E8YtvZpTimEvSgfG77AuPlXVbXl6B4p1AhDVrNvuLoK/EuUdg9
	 tRS7+luycLLZPpAahZ6M0sVd15rXeCK4e7nOgIOmOB2/9u2TInWmCBRBOvxotA9n4ILWB
	 2Z08JYRKkFVt+Kta7haQ3CePm8jahQqut/K6KWoU+zP1m7ZTxz6MM3MDb1xQTnM82tQUZ
	 4lCuvW8/TDLhG/hlqDKhBrfkMPeR/5K29hbkaG/jtXWvQDo/uT6Uhooqw2WTJhaQTFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350572;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Reason;
	bh=9+yA8YbpdOjbsO9y+ku2dN7aZRMs2DU1Pefod44pvnc=;
	b=T9cfW4JedEnhTN+x1CmV1qQXstZILqc5uqHJTljOLHjgDjnYJ4DrZc0kGjk20zgHJ51F
	 abfFnCWOXnJ8tcI+sYgad2c1VyrnJHV8C9oSny0bLQM6qxQV9/wD9bw7zWwDycg4ENkaV
	 /SVENrWPD9eiKuneKe+a5MGAX1JTpar4Cyq5og/pHeSTx3XZnfxulewZ61R83kNIkXUYa
	 vk79U4CfkStxGk1mm/kwXpDFN+XP2JIMGJh473GUS5Z88ylu+uek/bwNNbEPrqvo6GWI+
	 UNfnfjxMVKIX/A74qGZaqRK7uCSIaWkNXlZr9eztVyA4IgtfQBJIMfGohycqM2Vu2Ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=D9u96cjC;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=qGobfsY9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE373606A31D;
	Tue, 15 Dec 2026 16:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE373606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=D9u96cjC;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=qGobfsY9
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFFKOwN3507658;
	Tue, 15 Dec 2026 10:02:37 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=9+yA8YbpdOjbsO9y+k
	u2dN7aZRMs2DU1Pefod44pvnc=; b=D9u96cjCZz51KKguee/csIRu9Tym0UNkS/
	S8hvjhaMPdC383sZSg/B6NT21PfziZ+Lzwq1XdioZXAQT+irZTuTNc7L2x66mZq4
	6IEWigtj3qpQC0lkyKj9VmVuA8t8tQCDpRaNRokedyskUOyTvklQYjI70Y2jyu+l
	OXQ18TZW1do8BGivpZaTE0eIyW3TOwT9rnQcBJ9gc2ctnzgn09nJDxIX7Xqm7u22
	JtzUnDHGTK9r15XgOa/qJFepulC5HAgivqz91tPKxLfnFFC2fPejeIqXKoNTYaOH
	DcY7Y5zPSE91KYmWCKJjfW/8Bn5/jkAM+LHdPUc8jvBj5RUoM3kg==
Received: from sn4pr0501cu005.outbound.protection.outlook.com (mail-southcentralusazon11021087.outbound.protection.outlook.com [40.93.194.87])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jk68kgbt6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 10:02:36 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HrWLF8EUrzOlCntn2c94P6/icnS6vHb9x3zt7/q2hhOgtJo1HwrzjYIGWX3Wxe4z29lzUgYnalqS15kSv/pmaE084dcbUl+OW+iuIAho9h/XE5WywyxEnJE9dlVexQNG8pJp67dWrSoIIumRshiSL/Juo7ltlKa4K0AVMSLUjDYaNMZb0QklkelBvBAzTZ0w3JGmGV6W+2T0SbD1mQvIBwTpuPMCeqLH8IkYXZ4GvAiLQcH2bagG7IAydga5CxN6ZjzkFLmzJK1J+ex9avaz2fpwbskcAfVCi87vsre0vHBk347jIjXoh0rS0NPRqT6ono8a16AvkOAavtca1NS/lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9+yA8YbpdOjbsO9y+ku2dN7aZRMs2DU1Pefod44pvnc=;
 b=eAy021mCHXGygCutlEJiQ6VZRMPu+oTG4sRaQXLGwMzSVeKteaUiLB6v1G0OSaH9zDMZeud81xT7W6LgI0jb0s+fEHsMC4AthfYu5jWPKhikfeUOqqdlS1nZnulhHuFr2oA7BHv08xWzC9VMlJaN1yIJCjQevS2HF/u5BtSwnVhkZjPVCxqvBa0HnAqytPYlv2Git3eKovd8fqvAof1DB8q+iGUMdTMomvtdFT++V+7JdW3jnRvW9z+Nx/kgwmQc97F//UvD/sWG5wPwyHM4FtObU/l6iTbhyWlICbo8U2V5vvHYN4ory3pbipiVB7zPUv1oh87oD4ySRFflAnOFUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9+yA8YbpdOjbsO9y+ku2dN7aZRMs2DU1Pefod44pvnc=;
 b=qGobfsY9JKhEjWxGtm+P984GpXvGqXMefG50Kc0jaCgZEsU47inRNxv3I9RWwrL7LArN62YCuSofRzGyGpVjyYpXC5kIeJHfiFHiIX8l+7SUof1kZczTnKR8S1X/39KaKuRp+akIhKXo+xamqHNo605wHZjE3TAlPyEepDOkflc=
Received: from CY5PR15CA0083.namprd15.prod.outlook.com (2603:10b6:930:18::30)
 by SN7PR19MB6803.namprd19.prod.outlook.com (2603:10b6:806:261::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 16:02:31 +0000
Received: from PH2PEPF00048919.namprd05.prod.outlook.com
 (2603:10b6:930:18:cafe::42) by CY5PR15CA0083.outlook.office365.com
 (2603:10b6:930:18::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 15 Dec 2026 16:02:30 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 PH2PEPF00048919.mail.protection.outlook.com (10.167.243.75) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Tue, 15 Dec 2026 16:02:29 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 178FD406554;
	Tue, 15 Dec 2026 16:02:28 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id E873D820273;
	Tue, 15 Dec 2026 16:02:27 +0000 (UTC)
Date: Tue, 15 Dec 2026 16:02:26 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Lee Jones <lee@kernel.org>
Cc: fabricioakio@gmail.com, Richard Fitzgerald <rf@opensource.cirrus.com>,
        Nikesh Oswal <Nikesh.Oswal@cirrus.com>, linux-sound@vger.kernel.org,
        patches@opensource.cirrus.com, mfd@lists.linux.dev
Subject: Re: [PATCH] mfd: madera: Assert reset when requesting the reset GPIO
Message-ID: <ayFkktCytuwUnieL@opensource.cirrus.com>
References: <20261203-madera-reset-request-v1-1-fcad9aca3996@gmail.com>
 <179681568742.43862.10317206818155894808@kernel.org>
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
In-Reply-To: <179681568742.43862.10317206818155894808@kernel.org>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH2PEPF00048919:EE_|SN7PR19MB6803:EE_
X-MS-Office365-Filtering-Correlation-Id: ccb31431-58b2-47ca-dc18-08df5ac4d279
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|61400799027|36860700016|23010399003|11063799006|56012099006|4143699003|261009223027099003|6133799003|3023799007|18002099003|16102099003|22082099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	ngtdJpJsdKmOdPgroEEJogRVdscUQx+46yTaq/m8w4FCPu4cKvRCnze4Ge9Jm0O6+k575exNv5kbjU6YIFtjxPdPUulloN+DLwxVCdymZwiTaLGQ2mcBASOJovsCRkJjTvFP3U/FijrwdYfymejhz6+K+MDQAg1ttOCE9Bbl13CEE8QbLJzxq5pbvRPgq+RAEyvDhYxMca9/RbxgfoMnfSR+NVdc7nizbV2l/UkQAQRtkwX5BcoKBm0KUO1bq6RbQYN0oBoZ3NN5rx1eoJltOD6lkOYfHrfU8srGE/IQux9fRO9Gfus3SjsE3EsU1HBG3u+0RB/mU7meAAOBLDyzQIhpoxPwrGp/fkOqxp8rGieXtYG+4JBORS0g62CtRI5n51RWlpxWviDn3BV1oWKjlDYFCzZNIoROJzeTs9BsI3olfqD181tUiFRhasRgWe6b1Hy626ZxtByBm9Pjr8sRuTHZTIRJUEr3654aaOyWgeKuDYLwjuLNtmjHPaBACspMImQxbM+zsqVKruqBj1DWs2Y0HX0oGocunLBCfLCElYVKlKuasM527RqG5DOAhjtLI9JlaiXIfn/tpy/p4UtOMuPW2+XuqK+q2xQrQ6tKiyLMdjyZ01+O3NvKKTWCOcMDP5ROXYQfQPicJjsHbjCyr4YAWg4RsQcGcOX3YSp1c2mUmZp82P9U4rYZJSkVIlhVEmj+uXjYmbJoVR14Pnhxeg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(61400799027)(36860700016)(23010399003)(11063799006)(56012099006)(4143699003)(261009223027099003)(6133799003)(3023799007)(18002099003)(16102099003)(22082099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	95meOOvzNXv0/EcLU8AsqIIyG1w2dYSdOkdFzawDgSkpshhL8RHvD+/ajCwW6pyDXQ30J38PdyHhrN8aGUZb9dMbKwKq1quyhjpNmwEHR1hr3pyLGSqhlxeIkDzx38m/SUf0iomF/gWto5LwhhmEqHpTlpXkEf9y7HPAPxHcZ0WFmczvH14uUTYqpJ80xnS4QNYnqhIR8+YZ9txxUmK6RazBJtnIcjt69jFCI1bnBlCl+izWnLn2QvSg3Y6HHjeMIsIIzrckTz7irQYVThFFh3iTfO5W9E00cXXdKdEbzdfO3ZREprRvdI020UznqKJJu81b45cORNjC7LjfJsK09D5kHriUVPGV5FlHFwt4aQ3K+3ieU1T5alPNJBDClX9lobPlj8DKQjyrfPrRdPTiip0WqJQXYUZK16Q61O5zC8KW7m6QpOavsHLoimOlndKQ
X-Exchange-RoutingPolicyChecked:
	Z6C9igIelxYGAcdspZIjm7Yd6HhuekgVvmDgbvMyoS2n6MIUkisXi+6ke09/mG0LV4jWCHx2IlxFG2in8raoE5JwcEFam0o4EAc4mv3PkSuc/X3SLlyM6EsvokeIt1IR9ERiAXRo3XRWQ/nZKCuFN9V87tBl5i31N/KX60uhjHLGZwQdb7deysnAFItXB6uBYTqhJx4WcPFJ5mu98fZuPGd6U+//BHvDrIpifo2KRTtVcHL9qKUQQrghVqsAux6wUWcPgRGd/YAfbW9wFxj0s90E/FSYsNBujkeoW3oA5BjwO0uM/4uUBYPAj+0EWBdSIGhXHe48QQ6tkyDKo8CMLw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 16:02:29.8125
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ccb31431-58b2-47ca-dc18-08df5ac4d279
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-PH2PEPF00048919.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR19MB6803
X-Proofpoint-GUID: 1wkE6m7jHJTIkegmpHblwOwIK1894Jv1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfXy51xe5O8Bsd7
 lgKUGgR1EUd5Y/6uvchZ8zPPE6rhKQGWKXeytMKY9ReZq4zACBG06y3QNF/5jE3yxKfPHbg0QDm
 UNtbiULZbGJ+s79SDxEaQzfJHCKhARff7hTeUC7OYmkfEb5F1bd0E3+FGAtVmsCVZFN6t7hknP5
 ysR+HLI8NCEYNkhH71sypLjOl5gdDpy5J4PrMbkW2JiH547m/SL0PKvrYFUnet13gPbAh1gb5Nt
 66Pedt6rI57nvuNg69M2cF0sUnIl009AF5mzOouUqZONNtWRBRHXQTImoLIuTfifd2Bj/sXMKat
 b/0FUcpS7aHXvxJWTtrGGsu73KsX9Y/hXGC/+jxsAlugdmSCPneVT/ZVPbLM+Zmv4dHV+gQqih/
 cGVrfaztw+moxxcZUi9h9Fv/8alxqLa6k9iIGA6HJp6jHnhYbHoxvoXhoRRWEqO5/ZkMnkFTXH1
 /WuxgU91D/aFptmwCPA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX8jqMzYlTPIkw
 +ny8j1FSh4rExHUq52Ess1w9rcrCQxm0oV5iAhh90XiodJksnPmjMrWYZ5SdQtc1sRoPcX5ZSZf
 y1lvhN5cXmJUZFQW78tTAJpdG4r5dyA=
X-Authority-Analysis: v=2.4 cv=RcEFmFtv c=1 sm=1 tr=0 ts=6b21649c cx=c_pps
 a=rTqH417Se8lxsOiWxu6Vqw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=jaQEnb-3LdQCFF2BDW4A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: 1wkE6m7jHJTIkegmpHblwOwIK1894Jv1
X-Proofpoint-Spam-Reason: safe

On Tue, Dec 15, 2026 at 02:20:51PM +0000, Lee Jones wrote:
> On Thu, 03 Dec 2026, Fabricio Akio via B4 Relay wrote:
> > +	/* Assert reset, driving the line low whatever its polarity */
> > +	if (reset) {
> > +		ret = gpiod_direction_output(reset, gpiod_is_active_low(reset));
> 
> Would gpiod_direction_output_raw() make this cleaner?

Man, I swear I looked to see if that existed :-) yeah that would
definitely be better.

Thanks,
Charles
