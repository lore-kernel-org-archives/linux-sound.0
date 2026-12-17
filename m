Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797518669;
	b=x5RsT7sfyaI8HJi0kmOiTViM5Z8ndxKkkrd0c4+I6bP0GywFNxGyrifgVv75vE/zQz4Z
	 7+wRFmvANykg/CRv2KuqncY/k3IAhaH+ZCEaa9oMRwT86soKsM/5nXYFI43IhdlCcdtjY
	 mcH5mArB5gkTlAYyH1siHto6OrWg3xSZhmSy92fVaCCIenW44wYPxZe1qUwaMsHFfl5TQ
	 lHxD1m8pXNutKemYK/Dk0ZC7VEwDYqdAWIBvvVRq5tKQ/MKKKA+1Bj4/CxkEZk+ybzI8D
	 Zn7eCje+TXwh7t6XowjdJkcJFKlLPN/sNhvgY3ldxxUXdLFQwD/xRPw0Z7tj/9J4Fww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518669;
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
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Reason;
	bh=00XZYrnTJTgGA4vSG/IF537Io9sTzmzAfD6KfiE5BO8=;
	b=EKXNU0irfo7hj1vPc14pYaB67loZAnxjGjWWE/IVctvBw1Td+EbY3KhGYW01ZfyzY/NU
	 ncNpe3Fx2RLQdm2+vuKidr/ow3FpPFXKtTiSKPgnLt6agopDEQ51J46jBW0s5x56qZmRw
	 tN9nlDx1SCqA9wdIhIGnLUDQTQ6omRUi03DGcbfAtH3znheYThaKBY7n5St7bjtwuhmnX
	 Pcp6a/1Z0/E0kYSHlbHcUWSyg8gLLQPNalOXo1B0bARJeInoHj8YaQWOt4AeohKyFV8nw
	 tpELl7rDGb6/+TWJMIWXBf9InzHapfe14171E7sX2gXgRPobFLKKAKrv1dzSiCTLFPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=ekzMEoJa;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=sjs3aWgw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31873606A338;
	Thu, 17 Dec 2026 14:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31873606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=ekzMEoJa;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=sjs3aWgw
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHEFTDe4178205;
	Thu, 17 Dec 2026 08:44:25 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=00XZYrnTJTgGA4vSG/
	IF537Io9sTzmzAfD6KfiE5BO8=; b=ekzMEoJa9a5eplf2y4IeW7uRn5n25+BVH2
	rfzUajGsmPBG/ajL4RnchnkhQLCWmyRjmluG6r04SPB8tZdJ8AoJoee7fh/hH0EA
	5SX02yAMW5BmwNIwt15Dn4O7niupdnsyaQXLKHV7v02LkYAc6HpQZqjeL1I7Wimy
	8zm1yuenJpHeJWNETI031LX6Ud/y3eBIOOKt9zvWOLCyfliOZvLruDcs0TYIMCd1
	U7QuefVGJgyztYSuO1V+s1Yb+HAYjZa/TMbFG2NedBzlWnY4PcBK1hDcHXMxdCXH
	BNGvEBPpOnB2SS3YG0tcO5j4vp0F5gDA8SIuNekVBNK01YCaSdIw==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11023106.outbound.protection.outlook.com [40.107.201.106])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jmg9sr5eg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 17 Dec 2026 08:44:25 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SU1DsWNEqSE+++8V1ctiK7NIhhu6OgkhaRyPj0OHWNvuz/t2MK8A4+mzE0yEwuN4zrJCU0sMzHszcf4s66kgYBynAXeey6M92NIA6hirt7UQoXpfdQ/l1be1VPL5iK+hp4VhYpX2qU75o1Tlmh8Q1cQ3qdhweGocTFDCOP8tSqlT4KnKytUMa9Vm4VdlAfs4nLJyW+bdiKf5OvlfuaG6/hYOxO6fVbGQZc8xholo91ynJ51+jkhOwXJPAQgBUVJ0/xFFMX+jRS94CmxvfPuErZJPHMqVsIjvAJ1i7aZToMnXcMPyNrMqUC+ijDC9INKPma9fCIYez9slQ8GqHZkCow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=00XZYrnTJTgGA4vSG/IF537Io9sTzmzAfD6KfiE5BO8=;
 b=Rsf5McoGZhZwEpTFNCVtDWdeNf2bDjrqqHRyHbga3YdN6i/n7eT59/s/I9xlGbfoFaF4OxjPTpJnksRK/qbF3ScSUv5XFhOYKczd6wdjUE+JLkDNJdMaH+ZB7Zd19gSI3J2xG9jpemUu1BjtgeCOWVW1zJL9xJLV72MVkNwEtiKVcXKXd36khFYfTbcVv6rPT/U8WjZTQmNufndcVfhmsXiDZsVgCwLQldbozSgxqqACqUUXGDLN4nSNmO9FwZtRKexguOJAdTefxiblsvezcqjEGUU45GjJH+p0QcVqkwUVnkRXR/vdY82HTuQyVRxCyf7yXfNkotKL51Vd0ObNEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=00XZYrnTJTgGA4vSG/IF537Io9sTzmzAfD6KfiE5BO8=;
 b=sjs3aWgwvOv9U3k0p9SBPGsfcg0nBlg44PQh72rY6TcuRs4IXCxaXn9QF4p33sedQuLFiM/PMjGgSikC8zeuOevjzbXB9CjhHlHWF1HdUsYh2RV7vM7zXFBVEnbCLPK6QYv8I447YgKBGszEl3ufng6kIfodExpkr2/KaANM7oA=
Received: from SJ0PR03CA0182.namprd03.prod.outlook.com (2603:10b6:a03:2ef::7)
 by DS0PR19MB082489.namprd19.prod.outlook.com (2603:10b6:8:42b::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 14:44:22 +0000
Received: from SJ1PEPF000026C6.namprd04.prod.outlook.com
 (2603:10b6:a03:2ef:cafe::41) by SJ0PR03CA0182.outlook.office365.com
 (2603:10b6:a03:2ef::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 14:44:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 SJ1PEPF000026C6.mail.protection.outlook.com (10.167.244.103) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Thu, 17 Dec 2026 14:44:21 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id AB5B5406547;
	Thu, 17 Dec 2026 14:44:19 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 92343820273;
	Thu, 17 Dec 2026 14:44:19 +0000 (UTC)
Date: Thu, 17 Dec 2026 14:44:18 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Fabricio Akio <fabricioakio@gmail.com>
Cc: Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>,
        Nikesh Oswal <Nikesh.Oswal@cirrus.com>, linux-sound@vger.kernel.org,
        patches@opensource.cirrus.com, mfd@lists.linux.dev
Subject: Re: [PATCH v2] mfd: madera: Assert reset when requesting the reset
 GPIO
Message-ID: <ayP1QiApCGk1ecvE@opensource.cirrus.com>
References: <20261217-madera-reset-request-v2-1-2b008dbf9e46@gmail.com>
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
In-Reply-To: <20261217-madera-reset-request-v2-1-2b008dbf9e46@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000026C6:EE_|DS0PR19MB082489:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f70aaa0-f78e-4977-99f6-08df5c4c3c9d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|36860700016|23010399003|376014|82310400026|18002099003|22082099003|16102099003|261102123227099003|10067099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	XuwyMnYbK6yhgYT/Fyf+xtBeHdZdYeDQ7N5A+mM8U960Si5q18rxyyShi9dX3arS+dDiapJPQTlWD2JN5dBYmqUDcYPh5M5gF64Id33Uf7MZKEUa98FpuchUnLCzPkoqxG5oSfDBV3wugTzaNENDCxhEgCLNS7aq6G2fl1I0tWs0o2QldHGanfgGI2fo5J1IbP+JHEtYaWj035i+rHCgaARzshczUqVla0ynXqGlEe89pN2toUyuhsxZ0amn8WyAqzhrokpdt96x9N1u++JRdIRef79LKikdQ3f4OeVhrfAefj3kO8/NWUjy2b3Nwp2j/TaDlgo8MVi4oNYDNet/QGlt82uuX92l4/25KQrB0OTtnZ1C42/92ALFfAkZKtPlmFTRlkQtyh5yDb/IS50F6Bu9tu9PRIrWKg4F9+pTV9ooQ0MKROcPtU5tkMYVT3FvDkfcaYNOH8x16k0DakN56e7oT8KPZQnWoeAmMdBBGjf8Q8XY1gWNBNB06q9So0UcDMqIfh9Ip6D0XX+ZOQYVcGinHn7t78Tjhxlh8hI/dpkI40Xj5wU24krCdPMWct17yEN0xPCi1KwSBgrnJmbP4vXZWkkb07Llr+4+5yy5ilyJv0dKhILJ8rD15s/5ZCgaDpCBe/6BO3h0yeduiVDqoz/iNfdsuNxVtc6GSijDmx7IFpZmm9Ifdg/FQMYHLghY
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(61400799027)(36860700016)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(16102099003)(261102123227099003)(10067099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	i2ACmafNHNWB/8kmwUgUE09dV/fl4mlh5ckil10DPfACWapqdGXXwO3n0uN5TEo/lqxMZLkEtGM+PIyk2mOmOMjpw4FfovzlDwg++Vh8byCklo1fUoBwEUZa15vKz3eFm8CwoLMTHKq1TafGYwNY8CACxddQ7BkO6RodiP6cw2i1Ko4LDKOL/mR4lbIpkgPklhelA/kgecph35okXpDvx6iyGN+u2MqybXfVMaHuFQHb9UEL88vRrJV/ubiwfRFwrDYAJI412lWwxpsNCDxz3fptdNoJwSRnSf8xNcU417hKKcio8+oY7gkQ5jKnII/kRobFGuZRZeiKyv/7H/FN9sJqaWNoG8zxJ2wP4Ch0zT45lGZa5V1qkQJPzQlG9y2+lpqs1xCA4K6Ujrc2v7bRO3qAz6bqaC4PQ4eUxTAbcj9iGwTvOVnCG6UfqO9eWHdS
X-Exchange-RoutingPolicyChecked:
	WIikEeXwwUtSIAG+tybvpnBuAxPzoth3ekKDrmQdtN1Vwo9AtPqLbhNoytAoiS3F9QlYLr64YtRDNkwuhQczakwKCZWzLk4VE8bd3dEFYp9JAjR9ZHKJFNp/uM/Cyj9IZNbWkpAjlxmQqigPDNop5yQJrtFS9hzd16IDp/K1iaZ5zgEENWmskT/wGuYEJJk3fAuPGQez2aRIIy350dH4rqQ3f3pz64QlMxITlLfuz4JFElFLtsg91kgdEgQ0gfKV6PsAlAMcWEnVeFlZpq7D13Oc2VJoHI3+eKg6rxLexU9HhNCU8tFtZ3AqxKOqazKPrxBkl86JuEuAsA22dY6eeA==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:44:21.0944
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f70aaa0-f78e-4977-99f6-08df5c4c3c9d
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-SJ1PEPF000026C6.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR19MB082489
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX+GbkGAhsZfvq
 MiEQl+7U0g819g1kCQjMgaz7hzDw8PFNb6PiEgvMcpZ574bu3lCk/7SY0KgO1SUPfuQk2tkMZKY
 EQSBDGi+zmkP3gfuXMLVhClIs05aops=
X-Authority-Analysis: v=2.4 cv=T7UZ3PKQ c=1 sm=1 tr=0 ts=6b23f549 cx=c_pps
 a=wV8XywpTpdN/D77wxJdELw==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=pGLkceISAAAA:8 a=w1d2syhTAAAA:8 a=CpN0bFbLMMI2-2EFPbUA:9 a=CjuIK1q_8ugA:10
 a=ZXulRonScM0A:10
X-Proofpoint-GUID: sJXUhuh62SYdXWpsF24nWhL9mN8hL8MP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX1DXmTBIsHeNv
 0qfUDNKtLg10MIGjxaNOnpPC13XWHv3lFcvsLvxlCC6ncHyXE+aQaBMSOemZDmz7BD5XfU4hQG/
 SQ4s4BNw4nlf4nv2AZhIUDY2pgv1vW82ZM3DI7LYP7KnQGCKUVxKmpFpaCTMQ+Tja3Kwi3I3PJf
 TQquKG/opSMoUZljIz5Shdi6gX+Q7xAZwDaYFIL7mknZCuNDLDcS94/fsW9s7lWT4n6ybbrtAXy
 jx1qDnkiYIdGMjsKSltjFP7dejoCtKkMenredP638jOUiVLdo9XmaBdSvjGS5zHUUwdbYxiJZt5
 5mUFdDxLlWZnpDOgRZ8S5TuoxuDEh6WP3JMJ1JyVltBMEK5PgqvoFS3eDU8lAkA2UeQWJUJBjEE
 YJ4RXv6/74JW3WDKfDrvFwx9l8ptcAthfVS47TBH2cpIy1JSnMfx225PpGqf1J3Vi7gYJobLiL0
 aeoBqvfbA5uC4gVC5BA==
X-Proofpoint-ORIG-GUID: sJXUhuh62SYdXWpsF24nWhL9mN8hL8MP
X-Proofpoint-Spam-Reason: safe

On Thu, Dec 17, 2026 at 09:40:33AM -0300, Fabricio Akio wrote:
> The reset GPIO is set by raw value, low asserting reset, and the probe
> releases it after turning on the chip's core supplies. It is requested
> as GPIOD_OUT_LOW, a logical value, though, which drives it high when the
> device tree flags it GPIO_ACTIVE_LOW, so the chip is powered up with its
> reset released.
> 
> Request the GPIO as is, then make it an output driving the line low
> whatever its polarity.
> 
> Fixes: 16b27467f46c ("mfd: madera: Add common support for Cirrus Logic Madera codecs")
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
