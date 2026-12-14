Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.137.20
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797244007;
	b=FGIzAtS2xbdDz2vwgW0xAZEjsKUJc1yRfbx+TZeqLku59hJWkF0dIBc3Qut+eYKC/GI4
	 i/kd6T9scD/NbDGlDdmPIlaiAnwDgtjwAprJ4eOkarlDsYXFIb/pVdPCjJ2Of9nixFM/2
	 qpIzqf/4E2ins44jyEQ/Xom6F32viZFaiWhGk1dGLvzAPz+A7gbu4yrDZI8CC6M+xBgxC
	 Lj+x2U7V4P2tVtLk/tFgP2rcN0VHfQl/WnoctT30+Z+Z6fd8oMjkh6asWI3j432Q9SErn
	 Rpi+Th3BFtAV+PSL2QbVCOShIXoNwO0dva1S2viTldurD0hBsmC5/6ijanY0nmyWmiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ld-processed:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Details;
	bh=MZWaJjVsEmilRp6sTjbQVjswOhCq4jZCXUtYPmPBgR4=;
	b=LzBVy0Wkb4IAgt4wgE2SZKF1qP5XLi0Xg/wIGhQeo/VIRFcdNnnHOZ4evZPfgLGs/n5P
	 AiD7LA76RNWpU/9md+UyiMLIOBz5JFvaG6W19yoKfkNlvWfZvV8vhUttzPEh24TW/KkGi
	 Pk9rjppP2eUKtr9DAHpVTe/O/guKz/Dl3z2spDFNSWYvw7pYeK4cRBojgiMMNoiz91XlN
	 KFTSlu8Bwfpv64rIed9qvLyQuZxCeqyk++bQHB7WbS5hoVEXL+R+dgtGJ1M+9kH0jjuhv
	 jbhv6OFe2XHdyW6Bl215LGw5SJMs3M30Q17cRjCKAgiwKjkcecwc0AgQpML1ZwPbTnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=Dell.com;
	spf=pass smtp.mailfrom=dell.com;
	dkim=pass header.d=dell.com header.i=@dell.com header.a=rsa-sha256 header.s=smtpout1 header.b=d1TYLl4J;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.137.20
Received: from mx0b-00154904.pphosted.com (mx0b-00154904.pphosted.com [148.163.137.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B640B606A331;
	Mon, 14 Dec 2026 10:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B640B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=Dell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dell.com header.i=@dell.com header.a=rsa-sha256 header.s=smtpout1 header.b=d1TYLl4J
Received: from pps.filterd (m0170395.ppops.net [127.0.0.1])
	by mx0b-00154904.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7VJUR210787;
	Mon, 14 Dec 2026 05:26:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dell.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=smtpout1; bh=M
	ZWaJjVsEmilRp6sTjbQVjswOhCq4jZCXUtYPmPBgR4=; b=d1TYLl4JJB3DHtorM
	KhXkV5VMN6Ed93qWU1xb90ZoAumnjmd0g+vx+sSMv7OeAWmnO3Kzknow7GJfVCWN
	3d/soLwhp9e2J3szT6DeMESJO8TmPXTlDmMpvQmtFmS9SwvG0yt478xK490BmW+1
	IX51WxdBdDmnP31NBJzizC03wb4NxmjfX37rVyshlr+Gfp5AIkT867huL+V4dFpm
	I5MbRD4XSc3ump9V2hMstdrLN6JbKiBYCkBwTFWpc771FHZx+4kEIhpkCrcVOklJ
	Lazq94J4o/5jVYAwx0UftEE+4yPJ+Woc+A9ZPAcS9QbBmNM/ghLCfobYLo77kOcH
	hXsfQ==
Received: from mx0a-00154901.pphosted.com (mx0b-00154901.pphosted.com [67.231.157.37])
	by mx0b-00154904.pphosted.com (PPS) with ESMTPS id 4jh3tk54c9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 05:26:28 -0500 (EST)
Received: from pps.filterd (m0089484.ppops.net [127.0.0.1])
	by mx0b-00154901.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE9UZ471095302;
	Mon, 14 Dec 2026 05:26:28 -0500
Received: from cy7pr03cu001.outbound.protection.outlook.com (mail-westcentralusazon11010028.outbound.protection.outlook.com [40.93.198.28])
	by mx0b-00154901.pphosted.com (PPS) with ESMTPS id 4jjdvxgn51-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 05:26:27 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yfhceDlYFnTkH6lcNYFXNgpliiIO285gEWvgjNJt9WTVBX4f+J/Zsw126AVk68iyx93LswGnnUgVZ1ptCwGSxLZPjgk/TV8zZ5tGk6lI1+V/juN2v1hJvQrnHkr/5uFggmcxOeo41Drfsr3SPF5StJtUxEsR5YDPYviR36uZ32jnVrbmYXswJhP9I3EkOCC/xaTDZWOT/2qrh8eSNIX8uedtrpoSppb9ESkut5YckhKewK5SNt1W5X4iUvTqcWWKVD7o/BMzzn/f2Z3rUxvPS/KSbx+UoW58DbYyASwBlZ6VJm+LfHh0FAE/frQkdSdKQ8rFtooIhz0aDjsX3kADeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MZWaJjVsEmilRp6sTjbQVjswOhCq4jZCXUtYPmPBgR4=;
 b=B0G+Qj+8CDktNaaGJ4ESzkve2dlRPTFoB0bzDNTv1BiztbevLWClbQO7cg9NLG1TYiuOYbncLCfh6a8oBmTf/YKBcqyNbBhNwtes5q2hZe0usnnZHxROfRHD02WU++d/1JytUpfjrzElPMOO9sJpJnwIiP0m0/7sBoB/jw+XxbKMVqgjwWtQp5uZxPlikTJcBxgmI6SHipUGHiy2nrtJemd6kTFsU1c/XVwXvNqaLnTsZC8vk7/d8R9pc3GvMt9OY+3xrf4XNrndOqzRv2onYJEviImW3WWEJdTpIBkgqnPFNd9WyWxMG9A7NXEGcTfVl+Q0H7ZoXBNwjNSrrXRVzA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=dell.com; dmarc=pass action=none header.from=dell.com;
 dkim=pass header.d=dell.com; arc=none
Received: from CO1PR19MB5206.namprd19.prod.outlook.com (2603:10b6:303:f2::21)
 by MN0PR19MB5969.namprd19.prod.outlook.com (2603:10b6:208:37d::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 10:26:23 +0000
Received: from CO1PR19MB5206.namprd19.prod.outlook.com
 ([fe80::1814:bf75:7f13:8880]) by CO1PR19MB5206.namprd19.prod.outlook.com
 ([fe80::1814:bf75:7f13:8880%6]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 10:26:23 +0000
From: "Harsora, Deep" <Deep.Harsora@Dell.com>
To: "Mukunda, Vijendar" <vijendar.mukunda@amd.com>,
        "vkoul@kernel.org"
	<vkoul@kernel.org>
CC: "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>,
        "pierre-louis.bossart@linux.dev" <pierre-louis.bossart@linux.dev>,
        "Basavaraj.Hiregoudar@amd.com" <Basavaraj.Hiregoudar@amd.com>,
        "Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
        "Prasad, Prasad"
	<venkataprasad.potturu@amd.com>,
        "Saba Kareem, Syed"
	<syed.sabakareem@amd.com>,
        "Limonciello, Mario" <mario.limonciello@amd.com>,
        "Gong, Richard" <richgong@amd.com>, "N, Poojitha" <Poojitha.N@amd.com>,
        "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v4 00/11] soundwire: amd: introduce hw_ops dispatch and
 split driver into revision-specific files
Thread-Topic: [PATCH v4 00/11] soundwire: amd: introduce hw_ops dispatch and
 split driver into revision-specific files
Thread-Index: AQGf35omQP2GfJ0mtH7iil4mousEhLfXqmCA
Date: Mon, 14 Dec 2026 10:26:23 +0000
Message-ID:
 <CO1PR19MB5206A44491C409E2CD3B29DDFA502@CO1PR19MB5206.namprd19.prod.outlook.com>
References: <20261117071927.830373-1-Vijendar.Mukunda@amd.com>
In-Reply-To: <20261117071927.830373-1-Vijendar.Mukunda@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_a7bd41d9-d1d6-4f41-bf46-97f0241fcca2_ActionId=84176414-2d42-4e9f-8c40-23eb2536068b;MSIP_Label_a7bd41d9-d1d6-4f41-bf46-97f0241fcca2_ContentBits=0;MSIP_Label_a7bd41d9-d1d6-4f41-bf46-97f0241fcca2_Enabled=true;MSIP_Label_a7bd41d9-d1d6-4f41-bf46-97f0241fcca2_Method=Privileged;MSIP_Label_a7bd41d9-d1d6-4f41-bf46-97f0241fcca2_Name=No
 Visual
 Label;MSIP_Label_a7bd41d9-d1d6-4f41-bf46-97f0241fcca2_SetDate=2026-12-14T10:21:03Z;MSIP_Label_a7bd41d9-d1d6-4f41-bf46-97f0241fcca2_SiteId=945c199a-83a2-4e80-9f8c-5a91be5752dd;MSIP_Label_a7bd41d9-d1d6-4f41-bf46-97f0241fcca2_Tag=10,
 0, 1, 1;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=Dell.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR19MB5206:EE_|MN0PR19MB5969:EE_
x-ms-office365-filtering-correlation-id: 52f3b8ac-f392-4a95-ce3a-08df59ccb3b0
x-ld-processed: 945c199a-83a2-4e80-9f8c-5a91be5752dd,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|786006|22082099003|18002099003|38070700021|10067099003|261022075727099003|261026140227099003|261022113327099003|261021121427099003|261022105027099003|261021123027099003|261026121527099003|261028144727099003|261102123227099003|261102124527099003|261009223027099003|6133799003|56012099006|11063799006|3023799007;
x-microsoft-antispam-message-info:
 sNQvddr9t6YsRmB3vOoJXAHvpJJ5VZMhefa3TNVSK1mE1qVRzM4dincH4xY5OeUBOmNn0D4SHnOnwTzbFoCKH69IXg9A7KXA6g1M2v7hVmgCTYWasJT9pLUChp2UrZrdBCqxttx2tHp56nebzuOORfMr2sxl+9GV5dqyojAGOtPVAR7+/vNwV1rqwgq/iS6ND2Z9qGc0Ld4yOm4vfWeqkGhX7OmRQjoSKQ9uRCA3fRczaJ0qfRltSN9TfydCi950s3rpAHqQ5Q65lF5uYzEbvyQblr09r9/wBS2LrajQj4Eihj2Fe86CvsFNlSBtxsjGT7JL9ndOB4Mm516N3444QXXCemcPhXk6qqRBwaEr3oB+56b3bIWgyjIU9Aw3KVcL47491TgdvEJgxUhiCdndjQByL5GdquOHB4cTZq0H6z0e65NUMv0q+yS27B3y1CUAVxdub80BEtYCZuEnSJjpU2Y0OT0F7sFtf49jAeY5p3gSzSoM8sUQG3319by++O14pHV5PD+gw7eGYq3AVw1x9LLuOoEyRVd5HOw/TXpQJjMWdv/vMj7RLnoamogwNCwM9rG/jGDZkbT22wHInC/VTS3AtxNHM72nJRVPCYlfE2Zuhhc7mYdnobKVMUul49R4ush/M8IbEc4exrhTVfbiEkl1G/LVHr47ZxJpPTYpkoA=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR19MB5206.namprd19.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(786006)(22082099003)(18002099003)(38070700021)(10067099003)(261022075727099003)(261026140227099003)(261022113327099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261102124527099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(3023799007);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?mmknrTGK4+9EnrqJZMDfUpePPmstF9Njy26nx0qz1WCJ+ridzN1+HP4BruLh?=
 =?us-ascii?Q?LLSs9VxTk02nP5ly6Qf1uzBgfA+krTTrU/ZK9zw/heLKGdr3gNmY0ojVbHzM?=
 =?us-ascii?Q?dJ52HZ5AYZXTFq1aTLLAvkQPUHha308+vRFQYLldXCy9+qwTbOied4ATMO78?=
 =?us-ascii?Q?Ikv/QCPmxMX+e4akcr5PRhSnf9ohpq8aXWcSHf4icdklSjOpvn7Q8b4oboIC?=
 =?us-ascii?Q?L6ex89o8EJEPOfpDumLfGqMh0s5t6/kBnbFJGWmowlmHLgYaSsnCcBeWnhUS?=
 =?us-ascii?Q?bwnNo4DRhYGQwI9IX3E1IvMzA15CgkT/Cpd0BjakDHCAWmGYvRSaBD9vbru6?=
 =?us-ascii?Q?JpPJqrSJ/JhfGvJmftpcR1GB7Y9TYzDyge5DHXlhSb5dKg778lrwupSgIrzT?=
 =?us-ascii?Q?/HLt0BT/gP+DG+o6Yppz2UPKaDDerrx9FezMmVmjRMDW8vZmyryQBT6CJhMA?=
 =?us-ascii?Q?Eu9eGhpGU3QrBZjIgIOiRW81sRR17ZxU7QGEuVFWwiKT+xbuJyre2jBWOAGs?=
 =?us-ascii?Q?2+FWVBtRDg4hgDVla4C6h1gVU7xFl5mV1b+bh1HExF3zjuUfvnlbvesAi2mK?=
 =?us-ascii?Q?ztXFAA+x6c13pr8ReWlkwp1m2B56O2ECbNZcaEsAspgwkqwGlt9PlMbCIU0n?=
 =?us-ascii?Q?AHLZgwvgnWLJ7osjnPrAQD+2HdM4sVGF+49MaDpBBstUzHggYmoh/swFIrZ+?=
 =?us-ascii?Q?a7Hpm2zadoMlRDhoY8jRh3ckiCNaxegO74MjdAUKIFUZO42Bm9l3P4Z3ibjX?=
 =?us-ascii?Q?YuhLU6tlDCbueoooCfOn9HLN3PIzwJw1X6HONULaNvr1ocWsDry08pXLwMd3?=
 =?us-ascii?Q?3bT3Da9j2lbRTLawjqJFiQtTM4D2lkwigFHJjFZRbSHmQJ61n9aL/k3MwkVC?=
 =?us-ascii?Q?hq3h3QyBNheHXbHdfBYAyDqNaYbndybUaFLqITzx2UhF11CEAL0B1FLlDHUm?=
 =?us-ascii?Q?oVkdneO8psQq8I89cE1zNSghIXBg1KdhffTDPCmdDgLsxMYhQWkQmmph3U0b?=
 =?us-ascii?Q?331nQ48qPH0J9MSlpfg9VjkVh2hYbuMlylXULlsQZ4v6Y725EEXM8dQHT71m?=
 =?us-ascii?Q?7atWqLC5ouLog+KYyVp+aCzB+SrqpKAL3djXMphdI/BkJrDlNMwR2WHfBkr6?=
 =?us-ascii?Q?l8mhIadc30+IbqrMF+cH5sS4uBwgjEfChPbyzeALEB2TtAgPnQE4tTr9m4Bm?=
 =?us-ascii?Q?yXWWaihSNjsh84GQHInYeXQa+TNx7QHfgELwjchkMpKE9GQUkbPlZSCCZkmW?=
 =?us-ascii?Q?8pR7O8lOnhRVKz6oOS0N2KJVYGyMt+tk5T97uCskFdHEXPaEPOpZDmGAKInm?=
 =?us-ascii?Q?S1HMIpDs/r9c91+/jCObZ+9YP2cSf58qhn2yP+VTH3gSlIiMmRybAm/Dpph7?=
 =?us-ascii?Q?yU71wZSdHaKLjQHBfZzI/ar+Ll9paf4B6xwnkD9i64sLgPp/gnZ5kPdl0md1?=
 =?us-ascii?Q?MtNDb/+5vfz1ataVC6TKLdLvntbDDkeip1zWkZ+6ep9LVEXIG2pXvEWKdfh2?=
 =?us-ascii?Q?mP+ghFArE3gAkvMsk6hHqX+sDB+1MlYXgaPokq9kBzEws10dq/TrTT/dlr3H?=
 =?us-ascii?Q?0Wjnn7ATWxt0wztyZWM6Yc6aZjKy2irsuKz7u1avmMWJWsKomHhTsWY3DxYH?=
 =?us-ascii?Q?eifnIe+kBczMnrXDlpA6mozWbR0VlpUqsunK8gG9GEu22hZeSRoV9M6z4eJg?=
 =?us-ascii?Q?l9p9dmQtaWDGqpi24TsCWBSQJ/fxJrNgLqM1JT4GkBwSQmnf?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	gUptajl90sXi37zi6JyHsrX9pHQ7UTVnXywiuezl8NILOeZS61SKsNRkHq0RXME3mnVzAgNL1ApIxfd3THD8HXVXBeqeMVgGzM4XuWPEP68W2kENAVqzYEHBeuup1t0lSCuLRbrQxz1ZVe33k342Txf0CHkS3hi/0krCFILP3TVYtnJIzpcufRRKkD1iM0LbMihhTXqd6bwIotSGRv5mPLwRjZEpVi/KTjHw0R9v2RpWppK6PofUvA0xxre1O6mjTDtLtqOWQ+tvKTAUDLE3DA3Bpdd4tIKLXpA7nr3krAlHfbrzXZuLkzg8mfF/1DktVaAu+mRn5I5eUbUC65uk3w==
X-OriginatorOrg: Dell.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR19MB5206.namprd19.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 52f3b8ac-f392-4a95-ce3a-08df59ccb3b0
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 10:26:23.2505
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 945c199a-83a2-4e80-9f8c-5a91be5752dd
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ZcAe7QOIU6u8pdZmDiquNoPxquiMbk9VIEzXupVsk+5jLdduK8IcrfqqJntJ9T2z1k/VU47xyeCnSjd2WGmNrA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR19MB5969
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 clxscore=1015
 phishscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140041
X-Authority-Analysis: v=2.4 cv=SbVi5fRu c=1 sm=1 tr=0 ts=6b1fc454 cx=c_pps
 a=Z2e5DKjA+8LiMDv5v6mwwA==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=6gNNCFAoQcIphELLPWWu:22
 a=Qy6CKLcU0MZ4grw4BCWD:22 a=VwQbUJbxAAAA:8 a=zd2uoN0lAAAA:8 a=QyXUC8HyAAAA:8
 a=iLNU1ar6AAAA:8 a=fEq46Nq_k911hAlmpDoA:9 a=CjuIK1q_8ugA:10
 a=hlJyneSgMmFPbskH-t2w:22
X-Proofpoint-ORIG-GUID: cNQHd4pxvGNLln41WoiOEfijHKE8CNzC
X-Proofpoint-GUID: cNQHd4pxvGNLln41WoiOEfijHKE8CNzC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfXy4Pf/ZDLLk9x
 ldlF7gLlC53d9p3z7iteyfWb4YskY1OuiWAbuVcU1a3oJ1u4BIByBN1sXQKoxbcz5qd5Yw4SCBo
 KP9o4qOYqhQLQ7SHpDXNCU6bSqAjriU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MSBTYWx0ZWRfX0OFd9+xi/fe+
 lloL9wAJOHUmtCxNbO6s3t3uZorsq3lnOZ2A6N5Yw7F3tLe/vw8mVpMS04/Einai5SqvQLxnBdK
 Wobixg1hY1nsC/PyxICRKvGG0V+hHHl4RIepFBNv63WJiapcAXIIu9u2NCjwhePUipjMCqEsTSF
 oUyj/2zZX4Yj1BEdPDtajJd41opXdb3fN5NLov3ctN4/tDFQmEl9LUER9sAXk16pSLUZIzrrJwc
 FpOmI5hBvsxc5lqs0BzsNtToBUaG6deaV45CDmKOVOEC+s5sC9Z//+w4mDyBsnWrbNWMMbJ21f1
 TX09Tjz3fmtuyTWE/pVmn6n63MrCCqg9OK/e3sQPB4huIlklRBV6dhI/jdARwGpn2g+wT4OJZeu
 MqRJ6nvAVMEHrkvVm/i8ogymCOAviu8aiCfTEHoegjA25iwdfYD2OrufHMXKbhYWigmK7VWwoWG
 UVLvAEOQdYnk3/hoIKw==
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 phishscore=0 adultscore=0 spamscore=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140041

From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>=20
Sent: 17 November 2026 12:48 PM
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com; pierre-louis.bossart@linux.dev; Basava=
raj.Hiregoudar@amd.com; Sunil-kumar.Dommati@amd.com; venkataprasad.potturu@=
amd.com; Syed.SabaKareem@amd.com; Mario.Limonciello@amd.com; Richard.Gong@a=
md.com; Poojitha.N@amd.com; linux-sound@vger.kernel.org; linux-kernel@vger.=
kernel.org; Vijendar Mukunda <Vijendar.Mukunda@amd.com>
Subject: [PATCH v4 00/11] soundwire: amd: introduce hw_ops dispatch and spl=
it driver into revision-specific files

This series refactors the AMD SoundWire manager driver to replace direct ca=
lls to ACP6.3-specific hardware functions with a function-pointer dispatch =
table (struct amd_sdw_hw_ops). The goal is to make adding support for new A=
CP revisions a matter of registering a revision-specific ops table rather t=
han scattering switch/case statements across the driver.

The series also consolidates probe-time revision-specific assignments into =
explicit switch blocks, replaces fixed-size arrays in sdw_amd_ctx with dyna=
mically-allocated ones sized from the ACP revision, and cleans up a few sta=
le symbols and redundant initialisations.

Background:

The AMD SoundWire IP block was introduced on ACP6.3 and is shared by ACP7.0=
, ACP7.1 and ACP7.2 with minor register-level differences.
The driver previously used a flat, hardcoded naming scheme
(amd_sdw_*) with no mechanism to swap hardware implementations per revision=
. The amd_acp63_* prefix and the hw_ops dispatch table introduced here make=
 the per-revision nature explicit and provide a clean extension point for f=
uture platforms.

Changes since v3:
- Rebase on AMD SoundWire fix series v6 (23 patches) in place of v5
  (25 patches); all context lines and base commit SHAs updated
  throughout.
- Patch 6: expand @suspend_runtime comment in struct amd_sdw_hw_ops to
  describe how it differs from @suspend: runtime suspend arms
  host-wake interrupts so the hardware can wake the host, whereas
  system suspend disarms them.
- Patch 8: drop dev_err_ratelimited() from
  amd_acp63_sdw_read_and_process_ping_status() and
  amd_acp63_sdw_read_ping_status() for ping-status timeout; timeouts
  are already tracked by the cache introduced in the fix series.
- Patch 9: keep amd_sdw_fill_slave_status() static in
  amd_manager_common.c; remove the declaration from amd_manager.h
  (the function is called only within amd_manager_common.c).
- Patch 10: use local dev variable in dev_err() call consistently with
  the rest of the function.
- Patch 11: drop the second switch/case block from
  amd_sdw_clock_stop(); ACP_SW_WAKE_EN is valid for all supported
  revisions so the wake_en_mask write does not need per-revision
  dispatch.
- Link to v3:
https://lore.kernel.org/linux-sound/20261107161345.3411491-1-Vijendar.Mukun=
da@amd.com

Changes since v2:
- Add patch 10: guard DAI PCM caps by acp_rev in register_dais();
  replaces bare stream->rates and stream->formats assignments with an
  explicit switch/case returning -EINVAL for unrecognised revisions.
- Add patch 11: guard clock-stop register access by acp_rev in
  amd_sdw_clock_stop(); replaces open-coded accesses with an explicit
  switch/case returning -EINVAL for unrecognised revisions.
- Patch 4 extended: also rename pad control helpers introduced by the
  fix series (amd_sdw_pad_ctrl_supported to
  amd_acp63_sdw_pad_ctrl_supported, __amd_sdw_oe_update to
  __amd_acp63_sdw_oe_update) to the amd_acp63_* prefix.
- Patch 8 updated: rename amd_enable_sdw_pads() to
  amd_acp63_enable_sdw_pads() in amd_init.c; the CLK_STOP_MODE path
  in amd_acp63_sdw_suspend() now gains the same interrupt-gate and
  work-drain sequence present in the POWER_OFF_MODE paths;
  amd_sdw_host_wake_enable_by_rev() is called in CLK_STOP_MODE to
  disable wake signalling before clock stop.
- Patch 9: commit message reformatted as a bullet list for clarity;
  amd_sdw_hw_init_ops() dispatch wrapper documented explicitly.
- Rebased on top of the AMD SoundWire fix series v5 (25 patches).
- Link to v2:
  https://lore.kernel.org/all/20261013100306.2921771-2-Vijendar.Mukunda@amd=
.com/

Changes since v1:
- Patch 4 subject updated: "rename hardware backend symbols" (covers
  functions, op-table instances, and the register-offset constant)
- Patch 6: removed the forward reference to "subsequent patches" from
  the commit message; dropped WARN_ONCE guards from dispatch helpers
- Patch 7: commit message corrected; #include <linux/workqueue.h>
  addition dropped (available transitively)
- Patch 8: amd_sdw_hw_init_ops() now uses a static const
  struct amd_sdw_hw_ops instead of devm_kzalloc; amd_sdw_hw_init_ops()
  moved after amd_sdw_manager_remove() with a forward declaration before
  probe to resolve ordering
- Patch 9 (new): splits amd_manager.c into amd_manager_common.c
  (shared revision-independent functions, analogous to cadence_master.c)
  and renames what remains to amd_acp63_manager.c (ACP6.3/7.x register-
  level backend, analogous to intel_auxdevice.c)

Dependencies:

This series applies on top of the AMD SoundWire fix series (v6,
23 patches) posted at:
https://lore.kernel.org/linux-sound/20261117070906.803139-1-Vijendar.Mukund=
a@amd.com

Tested-by: Deep Harsora <deep.harsora@dell.com>

Vijendar Mukunda (11):
  soundwire: amd: rename AMD_SDW_MAX_MANAGER_COUNT macro
  soundwire: amd: allocate pdevinfo and sdw_pdata by ACP revision in
    probe
  soundwire: amd: allocate sdw_amd_ctx pdev array dynamically
  soundwire: amd: rename hardware backend symbols to amd_acp63_*()
    prefix
  soundwire: amd: remove unused AMD_SDW_MAX_FREQ_NUM define
  soundwire: amd: introduce struct amd_sdw_hw_ops dispatch framework
  soundwire: amd: dispatch irq/work handlers to per-revision functions
  soundwire: amd: populate hw_ops and wire all call sites through
    acp_*() helpers
  soundwire: amd: extract shared functions into amd_manager_common.c
  soundwire: amd: guard DAI PCM caps by acp_rev in register_dais()
  soundwire: amd: guard clock-stop register access by acp_rev

 drivers/soundwire/Makefile                    |   2 +-
 .../{amd_manager.c =3D> amd_acp63_manager.c}    | 934 ++++--------------
 drivers/soundwire/amd_init.c                  |  54 +-
 drivers/soundwire/amd_manager.h               | 258 +++--
 drivers/soundwire/amd_manager_common.c        | 809 +++++++++++++++
 include/linux/soundwire/sdw_amd.h             |  11 +-
 6 files changed, 1236 insertions(+), 832 deletions(-)  rename drivers/soun=
dwire/{amd_manager.c =3D> amd_acp63_manager.c} (52%)  create mode 100644 dr=
ivers/soundwire/amd_manager_common.c

--
2.53.0


