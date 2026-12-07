Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796609018;
	b=glt3EBaE9BoI4bDJ0oI4q5O2X8hL95nciT8el3mwmZUTOlMMg07rKjpnV1OMs5hgKJ48
	 2dsxoyo8A/CiMQlk+dVmV7+sthzFzC0WLP89ekyaE28/X9LXYKQL2tH/x6EFYnCb6+SYQ
	 7ijLoZCqp1ImLtTgGsDMaBPmkD/0GPAWEfXnmF7saML2z4motVc9JOhDkQ3LTroWAtGXW
	 jfzFpSUjjSyleeJIb08UHMLebufS4bY+rYm2LgfVq+39sjSnk9DOzZWFAzmnQiLveKkht
	 EJXXBBVUzNf1VYsSqEDpgKopjW3damdQTTxhn1XvmmgRxC4humjqdUNyXrAcZpvm+LA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609018;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=M3FbMlTdpdQcdrDulQk8VifqiDUATri6YBi6detrTyU=;
	b=ExOTD5XIjmjKsx3ueUhAWA55EPN7UOeKFFk1e4wlR9m7APpkziSMPd7IccMiT2EH4iZN
	 iEbTGBdIxtXciGx5BFzooKA8IEgXRn6UiiEqQBTM032tM0Gx6Bfn+1T2kdbLOOHNVXOfG
	 9onGNIbaudVW5wXahVh+N9CFb3BPGUnid7wgjHthf9tdNoBvSOXSoOzkiUQCACpVNJgey
	 KDzFJUXAAdZ6r0ssc8i0Nynva4Xg9KRQ+Bxf7mDvSP3nuyQt3ZZ8jFOf+Fj9pF9iOzWtW
	 R2bw1SAshRbp+F3V8JJfavPvI7stxEu/9D6mhSVGKfsIfs2k3CAjEO2+2DH74L95iEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KfmbPJ+R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F5D4606A321
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 02:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F5D4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KfmbPJ+R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796609017; x=1828145017;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=M3FbMlTdpdQcdrDulQk8VifqiDUATri6YBi6detrTyU=;
  b=KfmbPJ+RZavvlkJ/kUuG224eXbg6UwHup7D+jlVGOTz7HEjQDKOoOa+G
   FvKyrUVd1dLINCEBAiRbzL8Nu6sE1RweCpCNGz9c4EKNy2TYig0lFqUMk
   4SNONNHPsS3FPDJk4pbhb2Bgk8ZJlq/qq/IkMOp77b8O4sXydmJLitPSd
   Amt8Ge5LFf078PtAZVmEhZ/WVYusa/C1kw1YXlhCebaKY7NPmok4QZB7b
   brijMOeS38ly/URuzXhsnRolZ5d7ICtkGG0hWAPDHR1hTy4MlWNxgRiKo
   yN7uEgkOVVgwEniIeprbKHeCIgPoaLY3IxdNp9Bgiw0ltge7GWUnrjB8O
   w==;
X-CSE-ConnectionGUID: JruuWZ4UT1OzZKBvcQ1qSQ==
X-CSE-MsgGUID: pk8UcQuyQ9Oys23ffJ8smw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="259802"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="259802"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 18:03:36 -0800
X-CSE-ConnectionGUID: ldlhXAmBR/GYOH8WX7YoRg==
X-CSE-MsgGUID: UI4ttgd3SNS5p9OX+h7/gw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14385729"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 18:03:36 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 18:03:35 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 18:03:35 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.21)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 18:03:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dUhdO6QqHA2u0PZy/wYsCqi7PW9YQvonW3ydxS3qFkL4oOjlqm/rrtOCwI4DMT3lQeioEMv3A2sj2SQi8ccEtrLTf606yxUv+f0iQdMQWmEAorwo+pTmvuq4OoIPOoNAGoxbXS1rAJyNWUxur4IJ9J2jmLX1t7wMbaNT8DPHjsGs/zUxuW0koFHLdt4GRPVcCu/9LAFUz9PVE5aZon9jecdVXISyOsUwrSlNyfspOLDHGUkSG+78AWPXzR8z2mb/PtzvJ5Fxkj8nImFxkfSD7hKLAMWnSIcrnfUQHlVB0QDcuohbJHaYzlUh/j/1o0mjPvG4sjd96tdvMcNyUhxC+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M3FbMlTdpdQcdrDulQk8VifqiDUATri6YBi6detrTyU=;
 b=KtqL7tq8yt8FkqR+ePBqiiMoNbKGMSYY36GrssMi06gugRYW6evXiQW762L1SkBu3fFfNc/rOYhxUNHPmM8jBScAnaCR2zlZ48Hrl8bt2Ue0sq6RrOq5oQ701TLgDZdu3N8SyCA/YTRwPwBEHSiR7OZ5Ul/VwpTlKbuAXfye8P7OLPy+a6W3smTss7GYJKtEnTO4hxR0C0sVLHXTcm9K/2InuuLc+5QPRkiFb6VHornV6ZJtKP6yGb1P3FIEoCAvnDUCVJCSe8RAYNFKVy5okZ/pRK7tnjBpNiHK4eCt52+Zuv/F875X+/ynXUXTE16ll9djGRg0zqHJVdIAKvs1Pw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by CH3PR11MB8468.namprd11.prod.outlook.com (2603:10b6:610:1ba::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 02:03:26 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 02:03:26 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>, "Bard
 Liao" <yung-chuan.liao@linux.intel.com>
CC: "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>
Subject: RE: [PATCH] ASoC: Intel: soc-acpi-intel-arl-match: use dummy topology
 for cs42l43 + cs35l56
Thread-Topic: [PATCH] ASoC: Intel: soc-acpi-intel-arl-match: use dummy
 topology for cs42l43 + cs35l56
Thread-Index: AQHdg/0JW+1gxpEtXU+R9vy83o2/kbdM93YAgAPa6gA=
Date: Mon, 7 Dec 2026 02:03:25 +0000
Message-ID: <SJ2PR11MB842423E6B8D9E51CEDDB6939FF572@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <20261204143720.3631183-1-yung-chuan.liao@linux.intel.com>
 <sashiko-outbox-250034@kernel.org>
In-Reply-To: <sashiko-outbox-250034@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|CH3PR11MB8468:EE_
x-ms-office365-filtering-correlation-id: 134f7038-20f8-4aa4-4a71-08df540647c7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|376014|1800799024|38070700021|10067099003|56012099006|261021123027099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|18002099003|22082099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info: LJvoMaAr4WHtVD6D6Iw0ycoIvlXjpRF6xo9lLIqp06g7Ap8CB1YBG2tJ8yy+cVpAbOgK6xtFUt8JReoABi7YFLxwiqIdJ4Z2HO6gdA29MwAWT+uZhJJQM34nCjf/HhGXvHbC1VO23rexM4+eBt2sQQyTWGXVjBgguSJd5TSosQyzUyC5XHviXdvhaS8SoKkYLvpVd2+VA9FZep1646lJzvJGjkki620n6GRpz4pIx41OvGkjbHoweZqZjYX+f5Ur56gFTdvh1Y5WsEmg5Ov/cOHuiN0SFBZFWs4LhSZPq9aTnHU+fn+ou+/Dx3qcFg6bwQKEf62ZKLvxcDCyAfLCjlWw19f4qddmWtzt0JaOJApfKj9SKE0sSXfQtaiTM+SUCw2MzkXHnGYXJssPnkm/RM/OPad+ET1m0AgvLZvaqZOvGIbB6ZiEXB6abRdgzRYbdo61ZVKTLzjlwcHFreojvAxTMpL9R+HFRDveJ8snNA6DBXNZXY60tsAOPtkEpFcC1HvBs2bCU5fHq1TxkzdU2RSAhTzpjOBL7JUclM9y5WjTpOii75RAbB1ayyz6Q796nO6dpqI5IpcNWEPVBl2JoOJFP6PHL2MigK129keAXfH8AE9M0lCFfroOdFcCGD9f/0Wb8vi3sDZ2XUoo7QD8s8Q7Kh/HnGaE9zM/TyRrW9U=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(38070700021)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZlFZbjBTK1gzRWJCZHpnRGZzQTdxNk9uV2ZPcTZBU05hZjRlQUsyL1U4MGNJ?=
 =?utf-8?B?YUQ0U1pEV0gxQ0xOS1JzNStKS0dmL2lWT0Jhc2hTc1RTRlJVZEovcDhyY3o1?=
 =?utf-8?B?TFVpNmZVWHlGZ3UvenBaWTJsYXR1M0E0RVNkUWltU2Y0dEQxWVRCVWRGK3Zw?=
 =?utf-8?B?M09TWkVuTHBUN2cxaVdDSzRGbFZXYUxIZExObEF4eGZkK0hTVmhsQWhuNjU2?=
 =?utf-8?B?cGNOVzJya1ZjV2cvd08rZFkxQ2JvMVhrMU9JVGZFSGJEYm5CaGNtWVMyTkxx?=
 =?utf-8?B?S1BCbXRuU0VXR1o0MUgycjBCcW01VmhiNitwYmVrOEZNaEVEVlJYb3cwY0xo?=
 =?utf-8?B?di9YczBrVWU4ZmZ4djVuQzd6Ukt2TFZWQU1KeDNzazR2L0Q2U3FMWk5DQXJX?=
 =?utf-8?B?SERxYmx2cjFjcFJpWHdIbU16SWVDZ1JtanQrNVZkeWdLYmZkYVB4dFJ2Zkpi?=
 =?utf-8?B?RHBWaUtVekNva1hzVHNZdHIvdmxRVHZWeGFyT2NvSXVWQnhnaFBSOURvWXRm?=
 =?utf-8?B?dWxtMzFPY01TMzRlK3NnVTZvSXM3Y3Nqa1QxcjFqalg5cGJ1SE9GOVZCMVNo?=
 =?utf-8?B?cEpFRXlnT1dKakZmOE5vOXlQTk5hL3NISVp6OHZVWnREU00vV0VlRzBIems0?=
 =?utf-8?B?NEplQTdpYUFCMGg4QjhvUXkyRm9aeER1eFp6R2ZnWVl5WklrRzZhT0N0N2Q0?=
 =?utf-8?B?bGd0T3JWK0lvUFFQcVd1ODR6ekNZWks1QWNnVGRwSE9reHE3aXJTZU8wN1lz?=
 =?utf-8?B?RWdMSmgvZWZDR2FPYm1IWi9mS1FxYWtVU255WWZYb1VBdnBaejZjUkpKR1pJ?=
 =?utf-8?B?dzdUeTZJSkdEVW0xcDFnMHFOdGMvN0R2T0hXeW12MHUvcDJGbk1pcC9iN0Z2?=
 =?utf-8?B?MzdkcGR2WXF0TUs2UVJvUWpiRG5KK05NVzBublE1SjdaR0RmbHZqV3RxQk1L?=
 =?utf-8?B?dGtXUDlOOEVaRG1BTkwvTE9QalJsaTBoTjArUmdtdlNjd1Q2UHJPL204UlFz?=
 =?utf-8?B?RDJiTTdoWUNETTRQVDg0bWFlbGJWS0tTaHp3TU5sTFMxUDdUajFEdHNVWFEw?=
 =?utf-8?B?b0VDdDhnUkpqSit5WmRvS3NqcjNYeVdnSlBZczFXWE01TTNvNGdkRWZSOG9Q?=
 =?utf-8?B?UmZDSW0vckdIZ1RnRFRSNTUwalVyYVFwSVhzdXhacmx5R2l0b0JlRERDUXha?=
 =?utf-8?B?U3lJRVNCQytLQm53SWszVWlPaFdMT2RqWGJ6ZDlTVzZYWUZkQVNJZ0t3cVNl?=
 =?utf-8?B?TnVwTTU1emt1Z0tFQW9BWUpraVoxcXRCeFJJMHQxYnR2bVJ6MFhHWGorMWR4?=
 =?utf-8?B?NGp0VWlYM3lXY3FZRm9oMm1zQ21CWEFsNkpJRjFhWlZ3RUFqeGJVb2FjaFJO?=
 =?utf-8?B?WHlsZ2ZIcDM4NnJkckg5dEYwaTFHcnpCNFhQSlRnY2k0RXJqR3FDbnBLcDFH?=
 =?utf-8?B?Um5SdFJ0UjZOOWlPWDVuWUtESGhFZG5OU2s2WVFvQzBkenlNQ1Y5cms1akVl?=
 =?utf-8?B?Sll6Mlp2ZjlzbzNYRWNJY1NpOWZTR1QxWk5ReUZNMUpidEtCbk9nNHBCbG1r?=
 =?utf-8?B?Z2doQVBQWUtOWmFtUGRpbHFtUVJ2UUhoQm1aK1liZ0tEL3docEJXeExwWU5x?=
 =?utf-8?B?S2E2S1J4SnJjTHo3K0hlRXVYeUhNZnJTZkdlL3lLRTdtL1czRmVxUTU2MHBW?=
 =?utf-8?B?OXZxNlQvcmR3V1dhYmc4VWhFUXcwMWpCOVlpQ3VBS1V6VTBkYWV6MDljVklS?=
 =?utf-8?B?NitGZWFIcG00NkxtUmE4cEpYa3ViYXNYZXVZNWdFdkE1eS8ybUVvMUdkaytY?=
 =?utf-8?B?ajlZcUUxTjVyUmIrSjhFcXg4MFZsbzk4anlDb3VhdG0rZG92a3hKNXFIMkMz?=
 =?utf-8?B?TWpLYnFudGxJWndGOXNZdDJnSEVNbUtVKytEWTBjdWRtWWNaUGxnNWNLN0pi?=
 =?utf-8?B?RjljLzh6eTA0bjJ5ZjE1U0UzV3BKM3M3azB0VnJicm92WU1qU0M5NElqNzlU?=
 =?utf-8?B?WjZRTlllRGh2SVh3WnRHdE85TWhkNjIyL2t4cWFUbXV1cG93SmM4MDFEUU1t?=
 =?utf-8?B?blVPWXNUR3BoR1ZtUDdqK2hPNUJZbjY3bzdpTnFJQStQWkRrcG1RS3RKamox?=
 =?utf-8?B?ZXAyektiQ3ZmUU1NTGI0MkpadjQzampKU3I5dU9TUko5M1FBZEdCblczYXJT?=
 =?utf-8?B?bnYzdmdpbVlSY3QvVGN4Q0pTbkVmRHZwdW1DRDRXVUVSbVk5Nnk2L0xJMHpX?=
 =?utf-8?B?MFVFaUJxS3Zsb052ZXNwUVViMHRNYXI5aG1RQnpFcDkvMDF6ZFQzRGFzVkRm?=
 =?utf-8?Q?FFBhdFLBrvH1WkR+Lr?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: JJlNsrexc11CtX3o1v0eBlM3sqvoqwCEHZprkn9Oic76d98h7K737zSLc6qdWIUz8uT+6K/mNU0FLuRT7/HEH2NxxpbliWhg1Wb7ujzPsT5N4o4N+Sfap8v6Xao6RUIvGsaWMpeKx75TQu+t65HMwJELkrf+LcHCmQrdM7yxN9nRtIjsxKRf7hwF7zPqU2GVMBhWUMpPPCFlQIIDXvvNX4AxX1WSaIF28663nf8ANyrtjLy3a1WK+fm0VOU9fz0lnlAVF9TrxYdo3FztS9JTuTgJG2CdyY0BefAExl7WemqRAw0W/x6F4YFcqjmoiFqR+kNgd9oaXKnKXFaMClkp9g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 134f7038-20f8-4aa4-4a71-08df540647c7
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 02:03:26.0158
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zynA/5shKhaXBYe/0aXTbxXA3tKSYxE5Nhw+UDOPIJTNk6fPxd5uy8ZjYYyTiQtGjI0Pqbus8CtH5zOLvLNyVQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8468
X-OriginatorOrg: intel.com

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogc2FzaGlrby1ib3RAa2Vy
bmVsLm9yZyA8c2FzaGlrby1ib3RAa2VybmVsLm9yZz4NCj4gU2VudDogRnJpZGF5LCBEZWNlbWJl
ciA0LCAyMDI2IDEwOjU3IFBNDQo+IFRvOiBCYXJkIExpYW8gPHl1bmctY2h1YW4ubGlhb0BsaW51
eC5pbnRlbC5jb20+DQo+IENjOiBsaW51eC1zb3VuZEB2Z2VyLmtlcm5lbC5vcmcNCj4gU3ViamVj
dDogUmU6IFtQQVRDSF0gQVNvQzogSW50ZWw6IHNvYy1hY3BpLWludGVsLWFybC1tYXRjaDogdXNl
IGR1bW15IHRvcG9sb2d5DQo+IGZvciBjczQybDQzICsgY3MzNWw1Ng0KPiANCj4gVGhhbmsgeW91
IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQgMiBwb3RlbnRp
YWwNCj4gaXNzdWVzIHRvIGNvbnNpZGVyOg0KPiAtIFtNZWRpdW1dIEFTb0M6IEludGVsOiBkdW1t
eSB0cGxnIGRyb3BzIG1vbm9saXRoaWMgZmFsbGJhY2sgaW4NCj4gICBzbmRfc29mX2xvYWRfdG9w
b2xvZ3koKQ0KPiAtIFtMb3ddIEFTb0M6IEludGVsOiBjb21taXQgbWVzc2FnZSBvbWl0cyByb290
IGNhdXNlIGZvciBBUkwgZHVtbXkgdHBsZw0KPiAgIHN3aXRjaA0KPiAtLQ0KPiANCj4gY29tbWl0
IDc3OGYwODRhNzkyODE5OGRiOGFmYTBkNDA0ZWIxMjNjYmQ1NTdjNmENCj4gQXV0aG9yOiBCYXJk
IExpYW8gPHl1bmctY2h1YW4ubGlhb0BsaW51eC5pbnRlbC5jb20+DQo+IA0KPiA+IEFTb0M6IElu
dGVsOiBzb2MtYWNwaS1pbnRlbC1hcmwtbWF0Y2g6IHVzZSBkdW1teSB0b3BvbG9neSBmb3IgY3M0
Mmw0MyArIGNzMzVsNTYNCj4gPg0KPiA+IFRoZSBBUkwgY3M0Mmw0MyBvbiBsaW5rIDAgKyBjczM1
bDU2IG9uIGxpbmtzIDIvMyBlbnRyaWVzIHVzZQ0KPiA+IHNvZi1hcmwtY3M0Mmw0My1sMC1jczM1
bDU2LWwyMy50cGxnIGFzIHRoZSB0b3BvbG9neSBuYW1lLiBXaXRoIGENCj4gPiBub24tZHVtbXkg
dG9wb2xvZ3kgbmFtZSwgc29mX3Nkd19nZXRfdHBsZ19maWxlcygpIGdpdmVzIHVwIG9uIGZ1bmN0
aW9uDQo+ID4gdG9wb2xvZ2llcyBhcyBzb29uIGFzIG9uZSBkYWkgbGluayBoYXMgbm8gbWF0Y2hp
bmcgZnVuY3Rpb24gdG9wb2xvZ3ksDQo+ID4gYW5kIFNPRiBmYWxscyBiYWNrIHRvIHRoZSBtb25v
bGl0aGljIHRvcG9sb2d5Lg0KPiA+DQo+ID4gVXNlIHNvZi1hcmwtZHVtbXkudHBsZyBpbnN0ZWFk
LiBBIGR1bW15IHRvcG9sb2d5IG5hbWUgbWVhbnMgdGhlcmUgaXMNCj4gPiBubyBtb25vbGl0aGlj
IGZhbGxiYWNrLCBzbyB0aGUgY2FyZCBpcyBmb3JtZWQgZnJvbSBmdW5jdGlvbiB0b3BvbG9naWVz
DQo+ID4gb24gYSBiZXN0LWVmZm9ydCBiYXNpcywgc2tpcHBpbmcgdGhlIGRhaSBsaW5rcyB0aGF0
IGhhdmUgbm8gZnVuY3Rpb24NCj4gPiB0b3BvbG9neSBpbnN0ZWFkIG9mIGZhbGxpbmcgYmFjayB0
byB0aGUgbW9ub2xpdGhpYyB0b3BvbG9neS4NCj4gPg0KPiA+IExpbms6IGh0dHBzOi8vZ2l0aHVi
LmNvbS90aGVzb2Zwcm9qZWN0L2xpbnV4L2lzc3Vlcy81OTE2DQo+ID4gU2lnbmVkLW9mZi1ieTog
QmFyZCBMaWFvIDx5dW5nLWNodWFuLmxpYW9AbGludXguaW50ZWwuY29tPg0KPiA+IFJldmlld2Vk
LWJ5OiBDaGFybGVzIEtlZXBheCA8Y2tlZXBheEBvcGVuc291cmNlLmNpcnJ1cy5jb20+DQo+IA0K
PiBbU2V2ZXJpdHk6IExvd10NCj4gQ291bGQgdGhlIGNvbW1pdCBtZXNzYWdlIGV4cGxhaW4gd2hp
Y2ggREFJIGxpbmsgbGFja3MgYSBtYXRjaGluZyBmdW5jdGlvbg0KPiB0b3BvbG9neSBhbmQgd2h5
IGZhbGxpbmcgYmFjayB0byBzb2YtYXJsLWNzNDJsNDMtbDAtY3MzNWw1Ni1sMjMudHBsZyBpcyBh
DQo+IHByb2JsZW0gaGVyZT8NCj4gDQo+IFJlbHlpbmcgb24gdGhlIGV4dGVybmFsIEdpdEh1YiBs
aW5rIGxlYXZlcyB0aGUgcm9vdCBjYXVzZSBhbmQgdGhlIHJlYXNvbg0KPiBmb3IgZHJvcHBpbmcg
bW9ub2xpdGhpYyBmYWxsYmFjayBvbiB0aGVzZSB0aHJlZSBlbnRyaWVzIG91dCBvZiB0aGUgZ2l0
DQo+IGhpc3RvcnkuDQoNCk9uIHRoZSByZXBvcnRlZCBzeXN0ZW0gKERlbGwgUHJvIE1heCAxNCwg
QVJMLUgpLCB0aGUgbWljcm9waG9uZSBpcw0KZGlzYWJsZWQgaW4gQklPUywgc28gdGhlIGNzNDJs
NDMgZG9lcyBub3QgZXhwb3NlIHRoZSBTbWFydE1pYyBTRENBDQpmdW5jdGlvbiBhbmQgbm8gQ2Fw
dHVyZS1TbWFydE1pYyBkYWkgbGluayBpcyBjcmVhdGVkLiBBdCB0aGUgc2FtZSB0aW1lLA0KTkhM
VCByZXBvcnRzIEJUIG9mZmxvYWQsIHNvIGFuIFNTUDItQlQgZGFpIGxpbmsgaXMgYWRkZWQuDQoN
ClRoZXJlIGlzIG5vIGZ1bmN0aW9uIHRvcG9sb2d5IGZvciB0aGUgU1NQMi1CVCBsaW5rLCBzbw0K
c29mX3Nkd19nZXRfdHBsZ19maWxlcygpIHJldHVybnMgMCBhbmQgU09GIGZhbGxzIGJhY2sgdG8N
CnNvZi1hcmwtY3M0Mmw0My1sMC1jczM1bDU2LWwyMy50cGxnLiBUaGUgbW9ub2xpdGhpYyB0b3Bv
bG9neSBleHBlY3RzDQp0aGUgQ2FwdHVyZS1TbWFydE1pYyBkYWkgbGluayBhbmQgZmFpbHMgdG8g
bG9hZDoNCg0KICBlcnJvcjogY2FuJ3QgY29ubmVjdCBEQUkgYWxoLWNvcGllci5DYXB0dXJlLVNt
YXJ0TWljLjAgc3RyZWFtIENhcHR1cmUtU21hcnRNaWMNCiAgc29mX3NkdyBzb2Zfc2R3OiBBU29D
OiB0b3BvbG9neTogY291bGQgbm90IGxvYWQgaGVhZGVyOiAtMjINCg0KYW5kIHRoZSB3aG9sZSBj
YXJkIGZhaWxzIHRvIHJlZ2lzdGVyLiBTcGVha2VycywgaGVhZHNldCBhbmQgbWljcyBhcmUNCmFs
bCBtaXNzaW5nLg0KDQpJIGNhbiBhZGQgdGhpcyB0byB0aGUgY29tbWl0IG1lc3NhZ2UgaWYgdGhl
IG1haW50YWluZXJzIHByZWZlci4NCg0KPiANCj4gPiBkaWZmIC0tZ2l0IGEvc291bmQvc29jL2lu
dGVsL2NvbW1vbi9zb2MtYWNwaS1pbnRlbC1hcmwtbWF0Y2guYw0KPiBiL3NvdW5kL3NvYy9pbnRl
bC9jb21tb24vc29jLWFjcGktaW50ZWwtYXJsLW1hdGNoLmMNCj4gPiBpbmRleCBiZGRlYjEyMjVl
NWRmLi44MzdiZTFlNmNkYzc4IDEwMDY0NA0KPiA+IC0tLSBhL3NvdW5kL3NvYy9pbnRlbC9jb21t
b24vc29jLWFjcGktaW50ZWwtYXJsLW1hdGNoLmMNCj4gPiArKysgYi9zb3VuZC9zb2MvaW50ZWwv
Y29tbW9uL3NvYy1hY3BpLWludGVsLWFybC1tYXRjaC5jDQo+ID4gQEAgLTY2NSwyMSArNjY1LDIx
IEBAIHN0cnVjdCBzbmRfc29jX2FjcGlfbWFjaA0KPiBzbmRfc29jX2FjcGlfaW50ZWxfYXJsX3Nk
d19tYWNoaW5lc1tdID0gew0KPiA+ICAJCS5saW5rX21hc2sgPSBCSVQoMCkgfCBCSVQoMikgfCBC
SVQoMyksDQo+ID4gIAkJLmxpbmtzID0gYXJsX2NzNDJsNDNfbDBfY3MzNWw1Nl9sMjMsDQo+ID4g
IAkJLmRydl9uYW1lID0gInNvZl9zZHciLA0KPiA+IC0JCS5zb2ZfdHBsZ19maWxlbmFtZSA9ICJz
b2YtYXJsLWNzNDJsNDMtbDAtY3MzNWw1Ni1sMjMudHBsZyIsDQo+ID4gKwkJLnNvZl90cGxnX2Zp
bGVuYW1lID0gInNvZi1hcmwtZHVtbXkudHBsZyIsDQo+ID4gIAkJLmdldF9mdW5jdGlvbl90cGxn
X2ZpbGVzID0gc29mX3Nkd19nZXRfdHBsZ19maWxlcywNCj4gPiAgCX0sDQo+ID4gIAl7DQo+ID4g
IAkJLmxpbmtfbWFzayA9IEJJVCgwKSB8IEJJVCgyKSB8IEJJVCgzKSwNCj4gPiAgCQkubGlua3Mg
PSBhcmxfY3M0Mmw0M19sMF9jczM1bDU2XzJfbDIzLA0KPiA+ICAJCS5kcnZfbmFtZSA9ICJzb2Zf
c2R3IiwNCj4gPiAtCQkuc29mX3RwbGdfZmlsZW5hbWUgPSAic29mLWFybC1jczQybDQzLWwwLWNz
MzVsNTYtbDIzLnRwbGciLA0KPiA+ICsJCS5zb2ZfdHBsZ19maWxlbmFtZSA9ICJzb2YtYXJsLWR1
bW15LnRwbGciLA0KPiA+ICAJCS5nZXRfZnVuY3Rpb25fdHBsZ19maWxlcyA9IHNvZl9zZHdfZ2V0
X3RwbGdfZmlsZXMsDQo+ID4gIAl9LA0KPiA+ICAJew0KPiA+ICAJCS5saW5rX21hc2sgPSBCSVQo
MCkgfCBCSVQoMikgfCBCSVQoMyksDQo+ID4gIAkJLmxpbmtzID0gYXJsX2NzNDJsNDNfbDBfY3Mz
NWw1Nl8zX2wyMywNCj4gPiAgCQkuZHJ2X25hbWUgPSAic29mX3NkdyIsDQo+ID4gLQkJLnNvZl90
cGxnX2ZpbGVuYW1lID0gInNvZi1hcmwtY3M0Mmw0My1sMC1jczM1bDU2LWwyMy50cGxnIiwNCj4g
PiArCQkuc29mX3RwbGdfZmlsZW5hbWUgPSAic29mLWFybC1kdW1teS50cGxnIiwNCj4gPiAgCQku
Z2V0X2Z1bmN0aW9uX3RwbGdfZmlsZXMgPSBzb2Zfc2R3X2dldF90cGxnX2ZpbGVzLA0KPiA+ICAJ
fSwNCj4gPiAgCXsNCj4gDQo+IFtTZXZlcml0eTogTWVkaXVtXQ0KPiBEb2VzIHN3aXRjaGluZyB0
aGVzZSBleGlzdGluZyBlbnRyaWVzIHRvIHNvZi1hcmwtZHVtbXkudHBsZyBicmVhayBhdWRpbw0K
PiBwcm9iZSBvbiBzeXN0ZW1zIHdpdGhvdXQgZnVuY3Rpb24gdG9wb2xvZ2llcz8NCj4gDQo+IElu
IHNuZF9zb2ZfbG9hZF90b3BvbG9neSgpLCBhICJkdW1teSIgZmlsZW5hbWUgZGlzYWJsZXMgbW9u
b2xpdGhpYw0KPiBmYWxsYmFjayBhbmQgcmV0dXJucyAtRUlOVkFMIHdoZW4gdHBsZ19jbnQgaXMg
MC4gIEFSTCBsYXB0b3BzIHdpdGggYW4NCj4gb2xkZXIgc29mLWZpcm13YXJlIHBhY2thZ2UgKG9y
IHNuZF9zb2YuZGlzYWJsZV9mdW5jdGlvbl90b3BvbG9neT0xKSB3aWxsDQo+IG5vdyBmYWlsIHBy
b2JlIGluc3RlYWQgb2YgdXNpbmcgc29mLWFybC1jczQybDQzLWwwLWNzMzVsNTYtbDIzLnRwbGcu
DQo+IA0KPiBCZWNhdXNlIGJlc3RfZWZmb3J0IGlzIGFsc28gZW5hYmxlZCBmb3IgZHVtbXkgZmls
ZW5hbWVzLA0KPiBzb2Zfc2R3X2dldF90cGxnX2ZpbGVzKCkgc2tpcHMgYW55IG1pc3NpbmcgZnJh
Z21lbnQgcmF0aGVyIHRoYW4gcmV0dXJuaW5nDQo+IDAsIHNvIGEgcGFydGlhbCBmdW5jdGlvbiB0
b3BvbG9neSBzZXQgY2FuIGFsc28gbGVhdmUgc3BlYWtlcnMgb3IgdGhlDQo+IGhlYWRzZXQgamFj
ayBzaWxlbnRseSBtaXNzaW5nLg0KPiANCj4gRGVjb3VwbGluZyBiZXN0LWVmZm9ydCBza2lwcGlu
ZyBvZiB1bnN1cHBvcnRlZCBEQUkgbGlua3MgZnJvbSB0aGUgZHVtbXkNCj4gbm8tZmFsbGJhY2sg
Y2hlY2sgaW4gc25kX3NvZl9sb2FkX3RvcG9sb2d5KCkgd291bGQgcHJlc2VydmUgbW9ub2xpdGhp
Yw0KPiBmYWxsYmFjayBmb3IgdGhlc2UgZW50cmllcy4NCj4gDQoNCkFzIGV4cGxhaW5lZCBhYm92
ZSwgdGhlIG1vbm9saXRoaWMgZmFsbGJhY2sgaXMgdGhlIHBhdGggdGhhdCBmYWlscyBvbg0KdGhl
c2Ugc3lzdGVtcywgc28ga2VlcGluZyBpdCBkb2VzIG5vdCBoZWxwLg0KDQpOb3RlIHRoYXQgdGhl
IG9yaWdpbmFsIHNldHRpbmcgYWxyZWFkeSBwcmVmZXJzIGZ1bmN0aW9uIHRvcG9sb2dpZXMuDQpU
aGUgbW9ub2xpdGhpYyB0b3BvbG9neSBpcyBvbmx5IHVzZWQgd2hlbiBhIG1hdGNoaW5nIGZ1bmN0
aW9uIHRvcG9sb2d5DQpjYW5ub3QgYmUgZm91bmQuIFN5c3RlbXMgdGhhdCBoYXZlIGZ1bmN0aW9u
IHRvcG9sb2dpZXMgaW5zdGFsbGVkDQphbHJlYWR5IHVzZSB0aGVtIHRvZGF5LCBhbmQgdGhpcyBw
YXRjaCBkb2VzIG5vdCBjaGFuZ2UgdGhhdC4gSXQgb25seQ0KY2hhbmdlcyB3aGF0IGhhcHBlbnMg
d2hlbiBhIGRhaSBsaW5rIGhhcyBubyBtYXRjaGluZyBmdW5jdGlvbg0KdG9wb2xvZ3k6IHRoZSBs
aW5rIGlzIHNraXBwZWQgaW5zdGVhZCBvZiBmYWxsaW5nIGJhY2sgdG8gdGhlDQptb25vbGl0aGlj
IHRvcG9sb2d5Lg0KDQpJZiBmdW5jdGlvbiB0b3BvbG9naWVzIGFyZSBub3QgaW5zdGFsbGVkIG9u
IHRoZSBzeXN0ZW0sIHRoZSBrZXJuZWwNCmRvZXMgbm90IGZhaWwgc2lsZW50bHkuIHNuZF9zb2Zf
bG9hZF90b3BvbG9neSgpIHByaW50czoNCg0KICBGdW5jdGlvbiB0b3BvbG9neSBpcyByZXF1aXJl
ZCwgcGxlYXNlIHVwZ3JhZGUgc29mLWZpcm13YXJlDQoNCmluIGRtZXNnLCBzbyB0aGUgdXNlciBj
YW4gaW5zdGFsbCB0aGUgZnVuY3Rpb24gdG9wb2xvZ2llcyBieQ0KdXBncmFkaW5nIHRoZSBzb2Yt
ZmlybXdhcmUgcGFja2FnZS4NCg0KZGlzYWJsZV9mdW5jdGlvbl90b3BvbG9neSBpcyBhIGRlYnVn
IGtub2IuIFVzZXJzIHdobyBzZXQgaXQgYXJlDQpleHBlY3RlZCB0byBrbm93IHdoYXQgdGhleSBh
cmUgZG9pbmcsIGluY2x1ZGluZyB0aGF0IGl0IGNhbm5vdCB3b3JrDQp3aXRoIGNvbmZpZ3VyYXRp
b25zIHRoYXQgcmVseSBvbiBmdW5jdGlvbiB0b3BvbG9naWVzLg0KDQo+IC0tDQo+IFNhc2hpa28g
QUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIwNDE0Mzcy
MC4zNjMxMTgzLTEtDQo+IHl1bmctY2h1YW4ubGlhb0BsaW51eC5pbnRlbC5jb20/cGFydD0xDQoN
Cg==
