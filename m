Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796912973;
	b=YiLGLqZtnJiqH6iXinP+2Tzz6iET+rDV3HH/HC9EiCUFFgjg9V5tKmsufWGPgBJCCfwM
	 qB2uIr1HWjmu2cyur/bSt4M5Hfi9imhVP/DJkPBsvqyPaaNSJ7vzfj3Y2Q/q8tJ52zEtr
	 WIMhlAMrO2Fa/X/wmpo2zoMdhP5ocdAFjkmY3UHB3pLbU82wP86MN+nPt23rKSQ0Z0b2t
	 3xcQnpC0pZ3cYqK4VprCvOsRIaChTLVsEI6hnY3U+tYCSW1HGDyFvX97xzHg9cWFgoEPU
	 gsAqd8pzM22ro5eBPYg5U+zN/axy75kbL2p1OFbmjKiYXEQ4bCn9VDkMD+7LljpDTUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912973;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Reason;
	bh=pA8vvgSNIMePNoUajCcd+fAP3YGnxT2cdVTO+iGW9OM=;
	b=caucjIKSrrYPm2iiNf7E2WFA+EIShWNNmM9cVFsecg/NzmSK2syYmtyR93ftJks1mo3Z
	 YFeOkvobrnxWUZNO/eP3e8kOmmtSBZ9bsHyHLesS3kZIjiI5IXQqWCq7SbwFHb/Bxe6mg
	 oFcHqx1H4xgk9fqmr77pO/JNDF5/Ct+ICk4coDE/4+oYIY4PITKzLJe8hdKRo0f0K6ai1
	 PHxEzFiaNm69WEvMhZqC+OlVorpg2c/Lvx9ub2e/TnkiDJF1iR3UyUnJL6ihrBLUccqnw
	 jtSixzkHO8FCmpyA/kseWQzI/io10H0tKy+gVJTgEP5d4OBK+x5zW0RvsMJWMuHbJMw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=eX9y9wBq;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=oViXjvN4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA3D5606A32D;
	Thu, 10 Dec 2026 14:29:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA3D5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=eX9y9wBq;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=oViXjvN4
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD9xgg3553714;
	Thu, 10 Dec 2026 08:29:17 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	PODMain02222019; bh=pA8vvgSNIMePNoUajCcd+fAP3YGnxT2cdVTO+iGW9OM=; b=
	eX9y9wBqtGz51k5R+iWJMLMQszDdaSFjZ3x2nhaA9wE8dpqOnBhZcV+gDKT4FWFF
	r/+DtuhjQe1NVsdXnk5uZk3luyUPRnys4+kJ0rc4O/dW1Yw8owWMz7kjIhnVVc8j
	VbCyiqM4TWXCRdtiYrSxSnK1G7pyFP9SxAPsek/0DR5RxkJxEZCeyqR98ciBYbjQ
	kpKqaxPyC7FqBsiHfR/sG0OJg1pg41hLoaGc2lrpknaM3yT8FKi+WHkeld/nI2zI
	R4RFV07CcFEiRRwqb2l6TyU9jjwTHR/eAK2gZsoW9MdGGlbt8RLMaLGuLJiephPm
	yedBVMJM+6n33u/nUjguwg==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11021112.outbound.protection.outlook.com [52.101.52.112])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jf9u71uwr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:29:17 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RehrvVUVRKgZYaziF2xMn407wAKdr9+UTAJ2J09bSfZNAkDjCgFHtO/q6yBFUKdXorFQpH+czdw9324SIzaTDuP5HnnfdDxtCMn4WxUswsGKUR9WSDdZ/GBL6GS8Q8At0lWEYuxd4oJOCqsXLul6UTnUi3uPtCbeykaEXQNyUwb2Mfggiu7TMy7s3/3+ttjeGQ05yxJYYN4x/nATioKhG7DlTQuxVuWI1xCWDRbZomdAnAHeGh9foxJFNseCefJnw4bOulFhMzDiK306sevqYJsv50W87W33dVxJmFH5O0EVWIHSWaHc3LoqJlXJ7Os8msKYmE/bRrNKj7ufiUNbAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pA8vvgSNIMePNoUajCcd+fAP3YGnxT2cdVTO+iGW9OM=;
 b=dom8od5cfU8Q24SYj99B9sx8BKsHuLeQ4hEHVBJ683bHTu8N83wTZ54CZTjCq5L9pMQSSVDw4GDGYRWD7WYa4kxt57sIwdzHQDSaB8AW+xp+yoLAPSk/ZbT4Qdp71clEUrcj/y6NUjiNVB3R5ljuZC3VwDmywbTFyL+tFYYhuUq817Ru+Ho3gV/wxx+Mg5sRUqu+3Jk171GhSlFV28Ixebkh2rD19MmovTtWUm0TRck0w0Api8MNohlD7MsAhUTwkA6IMV7nlic1VSVi0/ArzTs9jEmudmBkeDbM8Z8qN47E9g0H2pvIZcLxsPaZihlnQLQ8oi/CcWwNDJV9m/EcTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pA8vvgSNIMePNoUajCcd+fAP3YGnxT2cdVTO+iGW9OM=;
 b=oViXjvN49Aln6wdyTYOHdxh57f/aY3cE5eT/3wgNFNZ3R/j9ZPk7iRrBrdEZUjFr6/hwHpailMJgM5N2rSxeeiWNcl+a1AC1YQ3pHxAu+FUl/alQYl0r9eTgPZ08EqeBqVB8FipXHPeUqJJxf/jz58B3vgBF8pB2JxD5BBNXI2M=
Received: from MN2PR20CA0045.namprd20.prod.outlook.com (2603:10b6:208:235::14)
 by EA3PR19MB9595.namprd19.prod.outlook.com (2603:10b6:303:2b3::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 14:29:01 +0000
Received: from BL4PEPF000003EE.namprd04.prod.outlook.com
 (2603:10b6:208:235:cafe::2b) by MN2PR20CA0045.outlook.office365.com
 (2603:10b6:208:235::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Thu,
 10 Dec 2026 14:28:57 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BL4PEPF000003EE.mail.protection.outlook.com (10.167.249.10) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 10 Dec 2026 14:28:56 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 15DD6406547;
	Thu, 10 Dec 2026 14:28:46 +0000 (UTC)
Received: from ediswws03.ad.cirrus.com (ediswws03.ad.cirrus.com [198.90.251.17])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id F3972822540;
	Thu, 10 Dec 2026 14:28:45 +0000 (UTC)
From: Maciej Strozek <mstrozek@opensource.cirrus.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Srinivas Kandagatla <srini@kernel.org>,
        Johan Hovold <johan+linaro@kernel.org>, patches@opensource.cirrus.com,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        Maciej Strozek <mstrozek@opensource.cirrus.com>
Subject: [PATCH 1/2] ASoC: ops: Fix volume limit for SX controls
Date: Thu, 10 Dec 2026 14:28:19 +0000
Message-ID: <20261210142820.1907103-2-mstrozek@opensource.cirrus.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210142820.1907103-1-mstrozek@opensource.cirrus.com>
References: <20261210142820.1907103-1-mstrozek@opensource.cirrus.com>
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
X-MS-TrafficTypeDiagnostic: BL4PEPF000003EE:EE_|EA3PR19MB9595:EE_
Content-Type: text/plain
X-MS-Office365-Filtering-Correlation-Id: 166ec367-cf41-4389-0b04-08df56c9ecda
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|61400799027|23010399003|7416014|376014|82310400026|16102099003|22082099003|18002099003|10067099003|56012099006|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	KoW6I3BPEKME94IFfS5LuN5FBizHQEEbr84ykjp3vyC9SccABTruyl2RJecplIfOpLeTFeiGPLBG0I7MoouuUbl6sc3adR2hOGf+wfsvT0t/rpqVlr28+A9kylLyv6LDn/lbfUb4fu0/YhbmwdqMaLtHLU6leHwO/+CdV5ukOC71hWCPP6aiJ+l8C4YOllV+15VmwV1TDZ1qaf3yiGSXxJz6d4mO0gqewhQsmxlt9YZYlDfLrTUYBnuuuiHpF4ZW+D5AbXWqn0AtTLQPFSTxz4V2chh+5ORXpPdtbU3Ku61VshbaGYkT++Yqo5CNwVQO1TtZjec/s4teNI78mHk1uY9b4Mfjhm+00TjiwVZWS9+UEOw4AIl7+lIo6An2na0J1UU9PrtC2dB0RpFSSp5fZlxcfoM3aOT+tKdxDu398FTSt24Cl8KyoqhXVvnLtkISSi9dwjtHkbWDhItVqGMJHRP0z34SsuS4LtIyyvq8vE/vZKh4oxVaImGmfjgZiHWoVBQ1bB5h0LEzWUfVwjzc9vjVSKDp0CwRBVfVsomLvdGkgtHHXS1sAQL6/6+rATpbuADLa9eMfTJRpc7WgCWfgiYoKdsGWzGn3n/o9S10g9L4UE4tAsMdNQ/qfEd2/Vfp1hLYpAIRAELPpSHEM+/iw1U14YtZ75vzgr1k/0MVaN8hvrAlErJAwDhIXuxNr+tw08hFANuto3zqFvMSYcpHyg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(61400799027)(23010399003)(7416014)(376014)(82310400026)(16102099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	siZUfnJvazfgfsM7d7Wsodg8dHZiLL6+YbDefaM++RkxMh/Kjswf7jxO5Nrkea2RAungYHLHjUUJx9dVVSLO6nHql2v3cbRxM0CR6UgATjDE5CeBccPRCltTct8Nm3xdBOknId1mBMcIRgBmq9uJrt4znytmS7D2w3TVe4n7PU4TIkJ2fDnDsm5Qure1BIa0NyJM+XtfmftOO4Pn+6fBZ7ZIlDZAsJAGvVP2KbzxwTEmSq+Gge+PtMwCrSMU0OD+OcS6sFnVx2nZuLifgI1zeihS8xmceMogun/suVkyu8MY0b0jBuoZjDBDz1HPyj20uaTYH/UfYmtSXT9PQhrP6k1wC48J9SrN9iQahRaxVozc/aELONj3z3LV4RG6BUIl6/TVof5ucFqVhM2WwdHbrxFxzMe336ya2t1ceHxCFt1HcdxwV7kXuufpCPhikgz+
X-Exchange-RoutingPolicyChecked:
	LM00UJzW0F+sftLptIQLFiVBQFsRNcFPW2y9xpeRRTBazpVhm1Wvl2fd9o1xzYbZ0uY6Fag3rYM2LgU0Vls4yv95sOsLS+HCOFgUxRds6KsaB+Zz5pOfonQOXuF2QtUnVbRGcM6iHBLWMyBCTdi3CwTqyGjIZWMakJg1AM+gD4sXvLX0i+tmYlzEUXapx4osBm0nG8rqBoCxVNzr0U64RvjBBot+/+Lx1L/4FdOfvXx5f6ffht5O0QrczEYkwTwnWWlN58yDSoJSRkKgHn3M5tug7RFU4CcMYx92MKyNFAcC5sncDfLOTudRU0/fZRI+ylNDWcX+tGXjZvS/CL1oVw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 14:28:56.9804
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 166ec367-cf41-4389-0b04-08df56c9ecda
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BL4PEPF000003EE.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA3PR19MB9595
X-Proofpoint-GUID: LnrEAUMlRSVyAb6OOdEh2v6Yb6vHebAx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfXyDQ3C6D1fyhs
 eV6nVdtlTmNDDhvKEc6EuIgGM3z2t8liNNC1qUlM1JllRb7nMBwOuGEFJRk58ibJa11CrzJByNI
 93NSqqXxXCPRW/aWlmj9H18otTqmHVs=
X-Authority-Analysis: v=2.4 cv=Q89HcI2a c=1 sm=1 tr=0 ts=6b1ab73d cx=c_pps
 a=mSR/hpqHDdeL9wXJcf1Q7Q==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=omu89ZScnUd740qFMZMA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX7JyyyvXJSadB
 lOMVjrg7G3CGcwiLo4ObP0R+3xeSD01uFo9Fife4qRoZ1N0VOa3FicQJ5uiihUSawLh+dXOD3VH
 rJo30WwTc7Cy7cHWB8Qb5mpD7lxPtHOdhZQig3QD0ANoDdzk31KlHj+SiM+UpKDcl3B5S15a8yP
 HuPz45NkrV5EmYlsYnKqzVnKi0gAbqaBhmIgjeWxET0ruMKC0v1Gh1FvPBALYYM8QY/rpyXrPNe
 XIlErw1kqtRiLcXDlpzY7VUWQNXxFLxg0lTkzjp/bY8cYT+2SboOcNAgA20HbmzCg7C40F6ucjg
 i2g59j4bvqdXacFif9FtFV8JihyFMgAt+r72lFh8zb7Huyzl107oN02ldRMkDacnm2KZabzhatI
 ZnHhLL+/2l/siKaiP9ieKquKsRoTqp44dJWstC8aMT4sI/l7UG10QB3wUj7G4T1rtZ4P6cgcYZ0
 uuKCDYB8a/6h5xx+aTg==
X-Proofpoint-ORIG-GUID: LnrEAUMlRSVyAb6OOdEh2v6Yb6vHebAx
X-Proofpoint-Spam-Reason: safe

SX controls define the max value as steps from the minimum. Current
calculation in snd_soc_limit_volume() can reject limits for SX controls.
Adjust the limit check to interpret max value as steps from minimum in
case of SX controls.

Fixes: fb9ad2448508 ("ASoC: ops: add correct range check for limiting volume")
Signed-off-by: Maciej Strozek <mstrozek@opensource.cirrus.com>
---
 sound/soc/soc-ops.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/sound/soc/soc-ops.c b/sound/soc/soc-ops.c
index c935571d43e9d..7927e5c3cbe43 100644
--- a/sound/soc/soc-ops.c
+++ b/sound/soc/soc-ops.c
@@ -456,8 +456,15 @@ int snd_soc_limit_volume(struct snd_soc_card *card, const char *name, int max)
 	if (kctl) {
 		struct soc_mixer_control *mc =
 			(struct soc_mixer_control *)kctl->private_value;
+		int ctl_max;
 
-		if (max <= mc->max - mc->min) {
+		if (kctl->info == snd_soc_info_volsw_sx)
+		/* For SX controls max is the number of steps from min. */
+			ctl_max = mc->max;
+		else
+			ctl_max = mc->max - mc->min;
+
+		if (max <= ctl_max) {
 			mc->platform_max = max;
 			ret = snd_soc_clip_to_platform_max(kctl);
 		}
-- 
2.47.3

