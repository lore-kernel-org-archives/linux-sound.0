Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796384747;
	b=po8/p2KVTmpbJZS672Z0DCzRachtsi/tVxf8OMvN0AtJLk1JE4j7ra6Ikj2LyIjXh2Kq
	 q3my3U+jQmknjVZXpA1I7tfrYo4pav4+6t6V3aIJ47rn5FPlJxIRD6X0TQR0OWCNO0Hb5
	 V5NH1AsYekWlHYxpe4OeSHH8AKA7xv6EllLakuL/FlalFWqmZ1BtQ2OXB3tLVz3082Qfj
	 5Ytuxe6UyPerdVOL3P0+adaEDGnQ/JRMv3S9vXvZyk4Ndn9X+RqHAb2d8T+noBus086j4
	 xM0m9okWaKvEfG648jL0LQMECutusVS5xHcaBrLPKozNHdPPM4m0CjezGfC25IcF66Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384747;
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
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=iONsYWODnDLw11Mb6wpmwGy7FEzoaXLlmMsY25wPjgY=;
	b=DweDL6QG8HeUIelB9iMCGWVoZpoIJML1jPAHUdmmGb6T/CEvpX8t29tqzqukB3KDsIFA
	 IPSexoXY5+YmK9Al9QD0DxQLMvKWaeT/aL3xI5loQVSB74ZPto7vZu4ubn5+HWe7rTdmU
	 ZbLBVunz0lxzeyZeEQwdDdzoRZYH6PR5DK/pZKKw+zlwvlaGi5yjiyJBlh4Mg3y8tee8S
	 1w18qe/20jKCaxWCtu9zOLGoAkOlrQHYG5BS+JlmUvECWU4saFHcP+I37uC6n2fVC9Fe9
	 2THiQLHgCBekuzQbycSWEJj3lmHgiJwQiq55vmHYCmkK8XCeGXFZFx9OVq7Lb9x8IjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Y0tRr6Bk;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=L40pRtaU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC3B606A322;
	Fri,  4 Dec 2026 11:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC3B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=Y0tRr6Bk;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=L40pRtaU
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYwiE1676170;
	Fri, 4 Dec 2026 05:45:32 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=iONsYWODnDLw11Mb6w
	pmwGy7FEzoaXLlmMsY25wPjgY=; b=Y0tRr6BkdhmaEAz8QTVSUVn0YcVgtc3kGV
	z0bb2oNklj4S+14kHgFzUYhqx1hlVJRdnqJSuFh9e6BWF93SSOexkPgDtxz4HAsc
	+vrcZKYGcsG5cemxYK0wPT7luBUR9twNDaFK4Wnf8JDDdu2sfsJ9R9/LdGvubGB0
	EewlRHdKeqNB1w4jk70ELxcec0ot+KU+3Ynui+gHqpuBhVfz76MHYb0yJHhT6374
	sIqD8AXOgTyMjmbotn9Xzng83qANar/hSqLfMuesDUaaEyUvVEwRCktHO+CNZcMW
	3uKvOiiCAEsPdQZU/k3VUJypPZk4rXzE6rFWPE36Wufs4Eo97w7Q==
Received: from bl0pr03cu003.outbound.protection.outlook.com (mail-eastusazon11022083.outbound.protection.outlook.com [52.101.53.83])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jbq970e1k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 05:45:30 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nW4pmxSUolOxlMpJn+KHsxEzQ3BZgWfzJ1ysQW+PkH+ibyLy1IC15XQH3OR9t855idvGGMTa4iwbgLItHdWqztCS+9YWbhwBLa4UVcFxP0zvDWfQ1Tb99HQUgDKYhkjt8PscsjvZC9PhxiVP8lcETZhS4cWeGYHwbDWTUjyYOfZOxC7X+GXtkxPTOZSV0tihgu2ANI8gj/LWxRnQIVBcUOSZwf5JGN/1f9vm+u+XZsW+0v4gApkXlM6lTIkgnHPF13qgCW94rnyzmr9KcD+dUdngfl9MeXvx5L+w3iigSt6H5Ge7uj7O2Yz5pGtIK8+GcOCJxy6L7yyYAzLwRUH3EA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iONsYWODnDLw11Mb6wpmwGy7FEzoaXLlmMsY25wPjgY=;
 b=Xrz+BSSOeWpk/MFyZvL8IKanejVOlm6YieDBMYpWhpEdU3O8ahzhEEXKD78PxhSHTfJ+RTka8rHvEjgCguidO0sjR0L5hh+sDS8xeomAJwUDvWdKTA2wtCJxBzkBeQP4nnXQ1lDnfbgA5JNpuD+OA6b3LkwIWA6xqvwzpWduYdFfA17AlDqt6tbZT7kq2hbarYciXVZGzyXqFyWba3vCFy0jwqjaU1mBd5rIvU53FoyOoaMxSixYV1wPJfAgyriNGPY3cvGYnliND9VX8M/CDGrbUx08VUT9rfTEQp/0Qmx97452smTPuVHU6M7p7MEGTCKVx7mBhVv1e2DRFidIUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=iONsYWODnDLw11Mb6wpmwGy7FEzoaXLlmMsY25wPjgY=;
 b=L40pRtaUjp5LtahUXu3xCrMObjwoYuykT4+9oHyxaq1C4jAouxhoEfAZN1WHtyEFHA4uQV/0MEviwiois7CjP7wQ7Ny4NlDC/IUGCGR7wf/dP1v/LfNbM9EP0j9E0ELDQ+9uFtOeccwwAX3zbR6s/ctPnpJTrDusdrvqq2VkrZo=
Received: from MW4PR04CA0304.namprd04.prod.outlook.com (2603:10b6:303:82::9)
 by DS7PR19MB5998.namprd19.prod.outlook.com (2603:10b6:8:81::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 11:43:20 +0000
Received: from BY1PEPF00026958.namprd05.prod.outlook.com
 (2603:10b6:303:82:cafe::39) by MW4PR04CA0304.outlook.office365.com
 (2603:10b6:303:82::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 11:43:18 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BY1PEPF00026958.mail.protection.outlook.com (10.167.244.168) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 4 Dec 2026 11:43:17 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id AFCEC406540;
	Fri,  4 Dec 2026 11:43:15 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 97D4682026C;
	Fri,  4 Dec 2026 11:43:15 +0000 (UTC)
Date: Fri, 4 Dec 2026 11:43:14 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: fabricioakio@gmail.com
Cc: Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>,
        Nikesh Oswal <Nikesh.Oswal@cirrus.com>, linux-sound@vger.kernel.org,
        patches@opensource.cirrus.com, mfd@lists.linux.dev
Subject: Re: [PATCH] mfd: madera: Assert reset when requesting the reset GPIO
Message-ID: <axKnUmLvt5eoB9r+@opensource.cirrus.com>
References: <20261203-madera-reset-request-v1-1-fcad9aca3996@gmail.com>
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
In-Reply-To: <20261203-madera-reset-request-v1-1-fcad9aca3996@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF00026958:EE_|DS7PR19MB5998:EE_
X-MS-Office365-Filtering-Correlation-Id: 866f114c-8c38-4471-678e-08df51fbca0f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|61400799027|376014|36860700016|23010399003|82310400026|16102099003|22082099003|56012099006|261102123227099003|261021121427099003|261028144727099003|261022105027099003|10067099003|261026140227099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	ovcEMj/lCId0jhIF6k1LpCjizFnzxYGGSzxlYdBXOqlgc2fQ0MD2MfhJMKFcCsWd7uAlod0l0v+GjKL/fS4ERjb3lO3N39PRqcqYsOV2B5XlNHP653REM0KErgA5SqezaNYV4skzXgVtQ2OSCW1tpklFm8FIXID0zUNPWfbVpU71SOnDIpn15RxtLJJqf2tWTyFLwKVVfni5ZRX/xNLU/2i0Quf2xza2ofE2aVTKytCR+LECfRN0/gkn9PxY7A4M9ynwHLuWAL4Jbt0eKgDQ1j1OkGyHo4wBJCnAazmAdTU+4Cknd1MAS/aagVptcM8CLpI+SD4VPjELT/MyiN9CRhNyNMg8KrMQZ8n53s7tdWPI/Y4KC63/0xHTwQ03CotHBsi+EWwK8kkYfAdgOcWir8dbWYRXbkaLZbdBXdytS2PErktD+GMZVL1A324VCGlNBjRm/uRO7iEmVfoYsy6YPztXSpJxt0Q5e5sdP9dlHVfPjsGFTPZ5Nuy+Z1lpc8A37JK2HHGnTCbpan9XJVb1qc0hX+qe3ev8fTx3WjCSW87pIZAmSzaLaskjaQS30eEZDa/vQivGrQLSVz0pc1jvHtjEz4AagfsOh74oOzpk/WomQ0r87HIlrbSAHIpqQyUPY6AI9DOcH/iJwmp/pUax9/RYsQt76A+WM2tCoWKAeXeX1c9C0xqwdRXA3yA6w+Qm
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(61400799027)(376014)(36860700016)(23010399003)(82310400026)(16102099003)(22082099003)(56012099006)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(10067099003)(261026140227099003)(18002099003)(11063799006)(6133799003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7LCpKzfrwnYfTmz2YIoMvXKUIpqNaGO14u0tgyvEbz3HRgW0TTgQnu9wxg+m487t7mrL1CBSjrMZWkTPCkT5yR9P4o3ZcOcZucsNgXcMhcqrnBYgrY6pkFHjNpp5SezBrZY1DmrelbIm2PZYYq3wF437eTuvnJCzQsJIMQ5kW7XhhjWPWv8+N0G2WusC0gjs8s7JWpyKbhB0hg8p+EymsvBoxPHYbyg6yriBo449c088aW564EXrZ9wPvMQ2l6H6TcyPrj6Pb9umps1qHdjNZWfxg/iDv1Ga5Tp5xZWYoTSxl4rOlSjQ5Z8zNQ0LDkaapP6aB0E6TqbYcIflLI6NIOVhUZbzbNY0Kmw9Cc9AsrQZtC6O1xUtl8ywZL1haIcwMqHaiS0RgrxVn4pSD54R2wzaMXNBsxOQCA9EvE8HEpcGMOayt9l3vkasCdGA6mDA
X-Exchange-RoutingPolicyChecked:
	O7A3nukmSPIgfbLCo8ckI4yNJt9wuDJQftyZ+CGMG1fZ+zs1ul/xl3J7khe7xuBoFMH/mdBf+kTnpLdO59DBA+ziKURz49mpq+tSc/oJfwcQbpy643GqX9w3Wsti5QywDXyvC/cjIEoFPQTLZFmCTY8Vkdx3SdMlJJgOoofEisT+PDIy/3+46GAKYxA6EDsfliMTchyIIyMLodsAzSDd1oXJDpkZFh8OBQOTUx/bColCmVFGd8IZZht3W191ueStR/nFBXetko7IvVWcrG9Gy8W4uDGoESneq5XsIjQ2JgtjuPtpPa5ojkuWfPOUPuPA5H/wLdXByTkJJK3CRjjQ3A==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:43:17.5376
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 866f114c-8c38-4471-678e-08df51fbca0f
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BY1PEPF00026958.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR19MB5998
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NiBTYWx0ZWRfX5+OEGU78MD+G
 meEcBZ9JcSSIPP1mcqn7ch8M9+IeWAZ42vnUX7LhKK3bgogMGM+PzY7KNCn9spMMps+Ffa5FkhY
 lBp/goF3K4B6cx48us2VHly+JeDld1tIvnfQ8LbrBYItNEwLqrvkweSOZl1l2HHEKm5KLctqklp
 mwQgaWO2Lu2rOyFT3z2TCQMzQAFCl+s62+JQHbjISAQ8fLgzottizZPkbE/i4SSKznsiViXHyRm
 MloLs0Lv8cvVBQyqIiX8YpY7vnPDFa73+mbcYBDYwkXV7eQmbDRXkbPB9yDgJNsVJXRVJMJjVTU
 /oUq0a2d8YIMRRrgDuITjfisIFlTulPUwBo+mH8u7EozIe3bQ6Bj2zWLCOPPKyTofD9dDgb1QTU
 Ybc5GMp3dK613b+JIfXarricl901wzBLhYP7cQ5lLPKQ8iZ/7GQnPAazdzqscUKwQPNqxRNMBVW
 wQXOBBtHpgxRAbtzeZg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NiBTYWx0ZWRfX7MCrAM+NkZEY
 JgApLOJJArajK/n9XnZd0Et1PvQLGHc8n+AtSzBqsDddtLtTRUPfz5q6eNq/ICKjTMjczRvWBU7
 X3axX6nPhF0QR9L3gvqj5EjtgBkK5Mg=
X-Proofpoint-ORIG-GUID: -JENCCqTOQSJgwxW-R9IgIUKXMoRLOC3
X-Proofpoint-GUID: -JENCCqTOQSJgwxW-R9IgIUKXMoRLOC3
X-Authority-Analysis: v=2.4 cv=S7BMU4sP c=1 sm=1 tr=0 ts=6b12a7da cx=c_pps
 a=DVU9CzI1isAN66r5aKV0+Q==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=pGLkceISAAAA:8 a=w1d2syhTAAAA:8 a=fgfXptBeSEgiIvFbfFIA:9 a=CjuIK1q_8ugA:10
 a=ZXulRonScM0A:10
X-Proofpoint-Spam-Reason: safe

On Thu, Dec 03, 2026 at 10:30:47PM -0300, Fabricio Akio via B4 Relay wrote:
> From: Fabricio Akio <fabricioakio@gmail.com>
> 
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
