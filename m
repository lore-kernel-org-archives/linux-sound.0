Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797339068;
	b=cmClhZA3wrxXGACkfVRK6iEFvPsLPXqGZvHn+OMkgvhyFazcnDYfvfax94iLA0QZPshn
	 sa+ZwQWN+xrG7ojOAWEX0t2A5RRio34tgOugr6dsJ5+SmyWbFhJ567FA3kTpPQZBKKs/Y
	 onrMWS/Wf8cEUCyJLTGhoFUxQIcSCKUN8u/h8EeEZGrVSkVWooZOEoY5lfM7oxAMAKa1D
	 IQqCP6OrgrlKpRkbffEfTYVUb3DdkqYP1pc7EnT5whTQMmJ1RKOQtYwnUJGX0nht4IJXM
	 ViawN5WyN3xOtWQvInR7wcS5d5Pw+cNf0ugLH+ysBKky3gD1lA18l5//4F7PIE7Hw4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339068;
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
	bh=U8lHWRFcw2cQtjY1Zfs2sOXkt9S2etNanJhASQgKPnY=;
	b=XmfMd9r3TRZDzeH5OHaguiJ8dBI8bNxA0NwwEpCT/uNq/ugeFF7ufGIKIbmz3H1c7/U6
	 mcG15vOivBG/t1fBI0CvTFB0DxP2xep02lJj9xSpFZVmxLNdnuk6bRh19SXvDY8JziyZF
	 NXvrnWRnsnDf2tBLgw+gD6WmOqGSHJ+6iwHVEkKaDa+H4LUm/+Fgritnairx7KxADN8aX
	 F1zCbgNoVpnW/YKDWbfFQUp7cmEIREqL34Nosm6jYawh8vqNz2J6abN3OQqjVHn9TX5eJ
	 rEyb7tOw5fp9ZEAk06Adc9z0WQi6LEcCElw/G6+yzJvDCtnqhKpz6Osg3iWI6LQQOnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j6wCfcGZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7717606A324;
	Tue, 15 Dec 2026 12:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7717606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j6wCfcGZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797339068; x=1828875068;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=ibVdtoVNwFIIbMHyZMRzph+GM2e1CuV3P5Vr/Lmm3TA=;
  b=j6wCfcGZm5HgvcP/eOVevAXGJxvbtq8AVrE91r+N6J1vPntHz1712BIG
   oEou6f2H9E6HxGu62QXFgSXbUptyUYqbCN68rNciCIha5PLmDZtrPBiDd
   0MeFWlM9LCdWIbAkE+DoNfX6CL0OSJDztoPTnLk3nuhz6J5H0iw/B76W0
   OlQxEQKoh7Yp9IoK69JPYXS3k/+UGzSU1PAngsaoOB8a1LeIQ7QzT1Rb0
   J5ntMuNcl4yK9Y8FZeYXbeHUZLJeVYZQCFQD7ZUce/zxLXZzCB6zsgRyA
   E9MCGVUz01jcBXWRHMnv+M+Gjg4xCs04pE4ik3uKDFgdGWEPxWfu7FMip
   w==;
X-CSE-ConnectionGUID: QtR6v94bTI2mj/BCXrtcpg==
X-CSE-MsgGUID: wRDNQ2ZTSg29LpbGBlnRdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="141435"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="141435"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:51:07 -0800
X-CSE-ConnectionGUID: z0MRCovXQb6qL2X3XxAQ8g==
X-CSE-MsgGUID: LVJFoEMpRrmeZyMO0dFX+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16798803"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:51:07 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 04:51:06 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 04:51:06 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.30) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 04:51:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NbDQAjKsll1A8X3c5/MJyKVb8Mk3kxR+4kBn1VjsDkIZeB9OClErAA85qrdhXRLah+imiLQnhFZKRX6i7vkR1R6JZcoSM8sEM4XPj7SYcmz4SY2JOKkjrLdnpOMmmbvWWd4+o/FwWiwTyNgFszNdRaDqK5Cub8CwqEDRqIesBc29741Ir9QV9ET6/gubgagJWIA6vlrORep1YrWfk+BuM6l8cxbubZGcgpNCezgn1dM9Jw/icYjbKDY8Yxf7bkXHG8uK9OX+AFP3jpLNnSB/PKqW2XFsDIrHsZlIKrxU7dHUjw3R2q//X03LJoQtCnbp9+PUHNVfti0/fJ8W4/rjjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=U8lHWRFcw2cQtjY1Zfs2sOXkt9S2etNanJhASQgKPnY=;
 b=HXlhgob5iEObT4YmrAvj4iiXh/RVCqmGNJOumZMjszblDYwOCF3wAceQ/E8FUIlrnrp+vbFcM118UT05ludkBpSKXhfVCI9BpQyBcGMs1OlRv8JxHYu4xcOEZ1JetY46Yi7MGBHYrj8P6g6kgIVzMLPHX4JupJ0Oc1SgqRgHQaU8qDgpTFsgZkFYjXPycXKXm5Y9TYIwAN1RUzwcL1/d6BHgJr5PSBaK+1jlZXEn7Z1DjTXPLi1ExR08FbuoD4TMAgn1V0BuB9koAUEVXH8dFTg012qTkYdcsYJpXBSQm16qa/KzojU5N9p8B6FHAlDp5qjagxaIVbnoOaWMpozxvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com (2603:10b6:a03:53e::10)
 by SJ5PPFD56E32CC2.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::859) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Tue, 15 Dec
 2026 12:51:02 +0000
Received: from SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76]) by SJ2PR11MB8424.namprd11.prod.outlook.com
 ([fe80::3df:33f9:59a1:da76%3]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 12:51:01 +0000
From: "Liao, Bard" <bard.liao@intel.com>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, "vkoul@kernel.org"
	<vkoul@kernel.org>
CC: "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>,
	"pierre-louis.bossart@linux.dev" <pierre-louis.bossart@linux.dev>,
	"Basavaraj.Hiregoudar@amd.com" <Basavaraj.Hiregoudar@amd.com>,
	"Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
	"venkataprasad.potturu@amd.com" <venkataprasad.potturu@amd.com>,
	"Syed.SabaKareem@amd.com" <Syed.SabaKareem@amd.com>,
	"Mario.Limonciello@amd.com" <Mario.Limonciello@amd.com>,
	"Richard.Gong@amd.com" <Richard.Gong@amd.com>, "Poojitha.N@amd.com"
	<Poojitha.N@amd.com>, "lee@kernel.org" <lee@kernel.org>,
	"linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v9 10/24] soundwire: amd: cache ping slave status to avoid
 spurious disconnect on timeout
Thread-Topic: [PATCH v9 10/24] soundwire: amd: cache ping slave status to
 avoid spurious disconnect on timeout
Thread-Index: AQHde/EyzF6IcmF0lUmWOaMLn3AolLdeLLZA
Date: Tue, 15 Dec 2026 12:51:01 +0000
Message-ID: <SJ2PR11MB84246FF6551B8809E6FE43EFFF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
References: <20261124085033.682755-1-Vijendar.Mukunda@amd.com>
 <20261124085033.682755-11-Vijendar.Mukunda@amd.com>
In-Reply-To: <20261124085033.682755-11-Vijendar.Mukunda@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ2PR11MB8424:EE_|SJ5PPFD56E32CC2:EE_
x-ms-office365-filtering-correlation-id: 7ff60ccc-e96d-4a56-1abc-08df5aaa12ef
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|22082099003|18002099003|38070700021|10067099003|56012099006|261102123227099003|261028144727099003|261021123027099003|261026135527099003|261026121527099003|261026130827099003|261022075727099003|261022105027099003|261021135927099003|261026140227099003|261022115727099003|261022113327099003|6133799003|261009223027099003|261021133027099003|261021121427099003|4143699003|11063799006|261021130227099003;
x-microsoft-antispam-message-info: /SBaIc0rlt2lpkrpALVqLV1wOOuo6Yjhhci9daWr+gCMq7fgh0JT8WHkYyNOtdDAbl4tHtPh+x4Dg6MCvJVkWhfSq7Vrr39x5leY1ejbL5DNSwykXQcuxHqV9FWnbIxSASOSwCHMXXBWh6vmZ8OrEyDxLYpuuZC9CixNwjiZkPeFho6SRgobzO57Nk01c8DsQ8k9AFuqRETjZBcY6XYVEVwypqeLWu7uCrS4R42/ktZ9uLSdrO8NjRo5RJoOFcZls2ur92acgrYSHKwcqAe/mKf2zuIBU7Rupk21h10JpLKEYXtRtk5qC9qekqcluF0I0AXu+zqYF6WHoYUDvujwklrHpUf5IjparDB8mQzP8o/hXO7qIQqvyjJz19UO/3MpXm61jnVequ2zo6RYU2U4jjuXXCqZUcvCCYKG6JPo1aJnpuylvkYoGSq3FDvK59xH4TA58df45lSl8adQ9uTQXQJNK9ow7zF/xxfx4m7rJqGB5PQJgYRFoc8aly93GSHtdEmN7nPQ39rNeLr7BeXA9bsgEBCn08fPQh5YeZrS9caXZ0NdsP97oyYXZaFhGzOF+jA3svE96LY6Wzk2Gp+T08iiby2WnsTGgG3vTmsAd/WVBcOQCsUwhMhYku07QOWIF4Tpf0xdhwlyCZUPFVSVFOiCtKQRs61zJ7dhIAOSGWiufmOBsR2N+wwXqJl9HfxHczAaQIj86veKlLlMeS38Sda8C7ijG+z1vK2fRQQWPSk=
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB8424.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021123027099003)(261026135527099003)(261026121527099003)(261026130827099003)(261022075727099003)(261022105027099003)(261021135927099003)(261026140227099003)(261022115727099003)(261022113327099003)(6133799003)(261009223027099003)(261021133027099003)(261021121427099003)(4143699003)(11063799006)(261021130227099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?HnU2T1SoGU1RktqbiKiELKdIhLVXNNPUQpfPsxtBQttpX8fimJ7LxQi48mBC?=
 =?us-ascii?Q?q8HFxAct8A3gGshQHcTWzwILNemIC2ACJsPVLKPQMlfKvXa36SKyl3+gywRY?=
 =?us-ascii?Q?ptyKe6u1V3htyT1jFQwg78qbZfVjIqi8pZtV8ezgm1QA50zAkagEhmvQBzE7?=
 =?us-ascii?Q?1YgM/gYRuEIMcWZTowYaJk+8pR1aXOHjTTVIgCuRUurVD5c/GrQrUfvDzspq?=
 =?us-ascii?Q?3tsCjqjc+tBzMquvdG/i2pH2/YJnyz+NE5l1TnQyero6GMnR4coEZxQQidK/?=
 =?us-ascii?Q?OMxcXyuqVH6Wlkyq8/os+86+UDr8KhSIx+WuIh94qSNwQBj/IOOj3TUMAl1w?=
 =?us-ascii?Q?8KO6jHHPAV+74MVv2JipGNT40qCZ/Y5njfRsdEO5bhj0QxiSsUShYEiRV8lX?=
 =?us-ascii?Q?qBZghdTZNS52CsOjaMuyGKVWopQfXbzBdwiYsB1MnBXo0+ioF4witpzr4UOg?=
 =?us-ascii?Q?Ar3GL6Do07Xk32oFJt+dbdwiotBMtN4kTAmdMrTeWIu/j/mgdqRUSCSYdT1/?=
 =?us-ascii?Q?ExjHr/GTAMmNy9eatnkSrKcuJFPH/TZD59JwYZfo4NPKPkJIa+NpUvCUyKKq?=
 =?us-ascii?Q?8makL0J5frYc+g6fWJwNCAoTdFqVeDiXwXxeR3LVMj5X4u/aKUVffHRYN3Lm?=
 =?us-ascii?Q?HJuRSzEMTrq66zAT4322QDVmA+QRKRvt+hO1BrFstgZ1lacV+N+1gd1NMxlB?=
 =?us-ascii?Q?TAHcVzV9qt8tzprw8zW1dtPSA0qJf1xdDTHBspkSlFyjYipM39YqHT6sgUam?=
 =?us-ascii?Q?UO6FS+27TM64vjsfHvWHfrP2IskEnMJZMSQMb52+fxtog67EfQo9bfJln3a+?=
 =?us-ascii?Q?rGN/hPO/Ri3sOY1WvZfA2Orv6gUjSo4QNI4DYuppG+teJk8uCnJgst9+AGCI?=
 =?us-ascii?Q?WmLnMem62HoD9BpFHdyQvCaqGFNiZXUn838pZpIYTnJ27eZL9k0aktsciaie?=
 =?us-ascii?Q?ydO1q6NL8gcXdvqib67NaNOWY07Aka+ntMngWWCAPvwfqZjMjGJwjs+N0oMG?=
 =?us-ascii?Q?ZUSv3sZHl4h+EdawAlHflveAcv9SaqfZNgrSBOeArzqYudrwg83N0C18Eh08?=
 =?us-ascii?Q?6V3zWo4ISAYXXJM6GxCsJyaidvvckNTOaNjesDJrPB1ACPVa0JHnyHjAKwwY?=
 =?us-ascii?Q?rQdroGmj37dGLQ+jwNCD2xZgMaaEZsGlKn1us4MnnBykXfDEtxg8ZFSZaJyG?=
 =?us-ascii?Q?1196s/eU+/ZQiJ/s3jJfrWIzYCTSuoKSrcqGgiUWpwromQxLwwzr0bAgYw5u?=
 =?us-ascii?Q?Jr/xRh9ES/PQKPjXzrA1NO+S7f2Iu8H3TYhP84NsXHMxq09cMnIq107diB16?=
 =?us-ascii?Q?PtJtBxPCu1cnoxmDqNFqZ13vUsBd2lTU3Xs6+TDTXkXU9cyIo/Mt9eLRe157?=
 =?us-ascii?Q?X+mqqkbTeS4xohLyKvbJHzVY094HDtst+UJvQZuv9OMmuE9kompQmgk3gZUs?=
 =?us-ascii?Q?Wjw9Q8xY9PJO4ER6254fK5TxxBIFD2SeO/UxyN3Dgt7jBsHStc5/ZVat9o9V?=
 =?us-ascii?Q?tVL9AD91DTsql3U6Pqc70A9K3unQlExh8hGYNzatapTT+fDJDPSKOCNT89Az?=
 =?us-ascii?Q?Nh8IS3v9Sjbfa5J1unm8sPUFSCT+H9IdUATmjSdvy7CfX8yw+oSiYwx84R2j?=
 =?us-ascii?Q?xgF3Sdv5ese4SnJ6vAF4Z1ksm/tliQGnG2KU7Ee+w+onPkT73yM5/yUJpzgk?=
 =?us-ascii?Q?RhT442wRnA4K/BopEbILckvEkabOJVO2lDRAWNhVCuM+MZ1K?=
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
X-Exchange-RoutingPolicyChecked: AXuX47Ay9qdjkrgv8Wz323Qz9RJ0CVryN8RVCfUwx6/bwxkiAwP0+mmIAaojlG5WHQ40ALB7oyFDeunVfuX1TQTCw2GT6nVOjwR5+fbj8Pkac+SufTVJaLaVb2PwGa9Cza+xRWVfzKfhM3dFICCRYe6BctbUy2rgDktkQ43ZrUxprEsC6WhTGNdyRg/bT9vCuxMRQRjX8A9uym0sUlayiOy1kSJOGReTK2MElmEPJayHwwUvWZfmdl3BMN/SPrWtxtn4NJ/UqqHuDyUGJljsfF4HPZw56op1pmlBZLy3oN1J1SlcUAZEtNqO7S+zVCbApo4CsHudjTV02d3OVuyS7Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB8424.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ff60ccc-e96d-4a56-1abc-08df5aaa12ef
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 12:51:01.7646
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nn0v5Jy2vRRRKm0j5cCi0x4UbiMBqe7WIkum0ov9Nrc06g0oCSEV1XkjwhrmMTCzfw2x7YScNJzBANNEuXQh7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFD56E32CC2
X-OriginatorOrg: intel.com



> -----Original Message-----
> From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> Sent: Tuesday, November 24, 2026 4:48 PM
> To: vkoul@kernel.org
> Cc: yung-chuan.liao@linux.intel.com; pierre-louis.bossart@linux.dev;
> Basavaraj.Hiregoudar@amd.com; Sunil-kumar.Dommati@amd.com;
> venkataprasad.potturu@amd.com; Syed.SabaKareem@amd.com;
> Mario.Limonciello@amd.com; Richard.Gong@amd.com; Poojitha.N@amd.com;
> lee@kernel.org; linux-sound@vger.kernel.org; linux-kernel@vger.kernel.org=
;
> Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> Subject: [PATCH v9 10/24] soundwire: amd: cache ping slave status to avoi=
d
> spurious disconnect on timeout
>=20
> amd_sdw_read_ping_status() returned 0 on a PING command timeout.
> This was indistinguishable from a valid "no peripherals attached"
> response, causing sdw_show_ping_status() to log a spurious disconnect
> warning even when devices were actually present.
>=20
> Add ping_slave_stat to struct amd_sdw_manager to cache the slave_stat
> from the last successful ping response. On timeout, the cached value is
> returned instead of 0, so sdw_show_ping_status() sees the last known
> good state. The timeout itself is still reported via
> dev_err() - the cache does not suppress the error.

The only user of .read_ping_status is sdw_show_ping_status(). Codec
drivers call it when they time out waiting for the Peripheral
initialization, to report what is actually seen on the bus at that
point. Returning the last known good value on a PING timeout makes it
print a valid looking status that is not current, which hides the
problem this helper is meant to expose.

If the manager cannot even get a PING response, I don't think "no
peripherals attached" is a spurious warning, it is a reasonable
summary of the situation. I'd prefer to keep returning 0 on timeout.
In any case, this changes a debug message only and doesn't fix a
functional bug, so I don't think it needs a Fixes tag.

>=20
> ping_slave_stat is initialised to U32_MAX in probe and reset to
> U32_MAX under msg_lock before any failable step in the POWER_OFF_MODE
> resume path, so a partially-failed resume cannot leave stale
> pre-suspend data behind for a subsequent ping timeout to report.
>=20
> Fixes: d8f48fbdfd9a ("soundwire: amd: Add support for AMD Manager driver"=
)
> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
> ---
>  drivers/soundwire/amd_manager.c   | 18 +++++++++++++++++-
>  include/linux/soundwire/sdw_amd.h |  4 ++++
>  2 files changed, 21 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/soundwire/amd_manager.c
> b/drivers/soundwire/amd_manager.c
> index 18ddd489ad13..7b1aa2a87a32 100644
> --- a/drivers/soundwire/amd_manager.c
> +++ b/drivers/soundwire/amd_manager.c
> @@ -549,6 +549,9 @@ static void
> amd_sdw_read_and_process_ping_status(struct amd_sdw_manager *amd_man
>  		mutex_unlock(&amd_manager->bus.msg_lock);
>  		return;
>  	}
> +	amd_manager->ping_slave_stat =3D
> +		FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_0_3, response) |
> +		(FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_4_11, response) <<
> 8);
>  	mutex_unlock(&amd_manager->bus.msg_lock);
>  	amd_sdw_process_ping_status(response, amd_manager);
>  }
> @@ -560,11 +563,12 @@ static u32 amd_sdw_read_ping_status(struct sdw_bus
> *bus)
>  	u32 slave_stat;
>=20
>  	if (amd_sdw_send_cmd_get_resp(amd_manager, 0, 0, &response))
> -		return 0;
> +		return amd_manager->ping_slave_stat =3D=3D U32_MAX ? 0 :
> amd_manager->ping_slave_stat;
>  	/* slave status from ping response */
>  	slave_stat =3D FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_0_3, response);
>  	slave_stat |=3D FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_4_11, response)
> << 8;
>  	dev_dbg(amd_manager->dev, "slave_stat:0x%x\n", slave_stat);
> +	amd_manager->ping_slave_stat =3D slave_stat;
>  	return slave_stat;
>  }
>=20
> @@ -1182,6 +1186,7 @@ static int amd_sdw_manager_probe(struct
> platform_device *pdev)
>  		dev_err(dev, "mmio not found\n");
>  		return -ENOMEM;
>  	}
> +	amd_manager->ping_slave_stat =3D U32_MAX;
>  	amd_manager->instance =3D pdata->instance;
>  	amd_manager->mmio =3D amd_manager->acp_mmio +
>  			    (amd_manager->instance *
> SDW_MANAGER_REG_OFFSET);
> @@ -1534,6 +1539,17 @@ static int __maybe_unused
> amd_resume_runtime(struct device *dev)
>  			amd_sdw_oe_ctrl(amd_manager, true);
>  		}
>  		writel(0x00, amd_manager->acp_mmio +
> ACP_SW_WAKE_EN(amd_manager->instance));
> +		/*
> +		 * POWER_OFF_MODE tears the bus down completely;
> invalidate the
> +		 * cached ping status before any failable step so that a
> +		 * partially-failed resume leaves the first post-resume ping
> +		 * timeout returning 0 rather than stale pre-suspend data.
> +		 * CLK_STOP_MODE leaves peripherals attached, so the cache
> +		 * remains valid there.
> +		 */
> +		mutex_lock(&amd_manager->bus.msg_lock);
> +		amd_manager->ping_slave_stat =3D U32_MAX;
> +		mutex_unlock(&amd_manager->bus.msg_lock);
>  		if (amd_manager->acp_rev >=3D ACP70_PCI_REV_ID) {
>  			ret =3D amd_sdw_host_wake_enable(amd_manager,
> false);
>  			if (ret)
> diff --git a/include/linux/soundwire/sdw_amd.h
> b/include/linux/soundwire/sdw_amd.h
> index c8bd8e1a4771..bf97c790c669 100644
> --- a/include/linux/soundwire/sdw_amd.h
> +++ b/include/linux/soundwire/sdw_amd.h
> @@ -82,6 +82,9 @@ struct sdw_amd_dai_runtime {
>   *   only OE was disabled; in the latter case amd_resume_runtime() resto=
res
>   *   OE only, leaving keeper and schmen untouched.
>   * @power_mode_mask: flag interprets amd SoundWire manager power mode
> + * @ping_slave_stat: cached slave status from the last ping
> + *		     transaction that returned a response;
> + *		     initialised to U32_MAX ("no valid reading yet")
>   * @dai_runtime_array: dai runtime array
>   */
>  struct amd_sdw_manager {
> @@ -111,6 +114,7 @@ struct amd_sdw_manager {
>  	u32 wake_en_mask;
>  	u32 power_mode_mask;
>  	u32 acp_rev;
> +	u32 ping_slave_stat;
>  	bool clk_stopped;
>  	bool pad_fully_torn_down;
>=20
> --
> 2.53.0
>=20

