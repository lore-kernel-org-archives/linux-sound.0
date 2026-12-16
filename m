Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422149;
	b=RkS9hARImfi/31vXay4Aqx9IycBZFYIp5ZgyZjm2J2FN7FLQwIhc6Hwv9thJd2HaGS/p
	 PFUUIa3YgdlKsfeIFz7eYpOFfC8po8RuDOwmAMcRG3sWQY2yiEG8Rd80hGXvevIuQyW9m
	 IMu85PBTiSh4idvGZniq4JML/ExF1qn/u9mSoNl8hRxRpB5CdcDq5/db3972+exz73fmq
	 HvUh7LZy1CUeHffsl6swiLup00k4ni2hW3GYMQuECSXXTqxqMWB6auYl2CDqTTnut9ljm
	 jHFH+gTyMu7KXYUUaLN/y25wY7unvTA7n5Yma8piV4POIrhCFwzfx7xjdh3kkt7Djvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422149;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:In-Reply-To:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zW5yl2J3lQxPvQobXMkCVXGnUVI2ERyUCI1kVXq4/Lc=;
	b=mlkFe3oSmZeGillYR/fdiACM3yXGux9U7763+f45v1UWMND3IAxfE3ILE2rnUmYXtBeP
	 eVIiJkQuHhrh1w2S1vj1PsKmVAMEybOOxkFA/wavgRTmfgZUrRpL87FEX3XXEq9oSrbJe
	 s9dThfgfdkEmTJGRavC6XuNHKzHfpTjvjqNA3IRVRRfFGdwwnb6b/soQQU/6KX2Wgel9P
	 +ceJi9LBlSyhSGhU8HcJwHTx/2njiFl1ZjsYWEeiAp9QByeSt/hUxnucPRg7vS5ElnFn3
	 bKJK0HC0JIcdbjX0mVqae2rCzJrLdpjT3rgKsUErmyVZYkHmUurJJgKg00A7EC95NVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=cnbpHRcs;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=qBd7VHii;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E100B606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E100B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=cnbpHRcs;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=qBd7VHii
Received: from pps.filterd (m0167090.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBd2GT2214821;
	Wed, 16 Dec 2026 06:55:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=DKIM; bh=zW5yl2J3lQxPvQobXMkCVXGnUVI2E
	RyUCI1kVXq4/Lc=; b=cnbpHRcsSntvLfsx9teVNaPn2DrpCcBB/NE64GlFeAMuT
	AX248T+RFppaLiLN26WKZq91nDgHxscp2bDgiBthChiZzu2J7nPwi98LMovDgyFG
	KjZ5nNVuPLZKT/n8J1223GK51guSObBSPhaHi2O+mIIE+dAK/eGv6RDgCf1C10mn
	CBFCjerl04z9J0hphbe55csKcI0Ea+aEeMcP0gCJtoDjxDF6FDcQBgLSQazrMjWP
	bxCo9pUzmC2Pd997wEtbva1Mzau/bmLP/UGd6GbHf1hvXrVgb/GZ4eb7KCWllICx
	/++IAFJLVefO4TGOcW6t/kseT3OENtvZOBBJQra3A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=DKIM; bh=zW5yl2J3lQxPvQobXMkCVXGnUVI2E
	RyUCI1kVXq4/Lc=; b=qBd7VHiink6NmZPs1NdgctPk3LsbCN4qbpA+Offi1GLBQ
	N/mYCXmVuVxhQ7s7xUI8Fi0s5PviUmw7SKoxSCLMkL48BOXIqMDRPC0XI+JQGWyu
	5hEhY4dczAk4sx+2z+I+i+VNU4Os0ua9KLfEpuBD6GFBZlXuyuYlDaLnNhvABDMx
	N9B6buTqXFz12z8oujS+PZZfTrnO1Thx+B2H0Bgo1TqWTjEzvw+fE5GK4KiiGuw9
	3/kHhMfcGMtqW72IjZQ/TKhIqONAAC5q9qN/7LEAbHsExp7o2jwk1ARVqaFkfTTT
	rv6iI29O0Dl87YT7+dbIh9eSu7XJUSrM+aHGJ+ZVQ==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011044.outbound.protection.outlook.com [52.101.57.44])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jkenvu2es-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 06:55:35 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DxpYViUr4xUv6YJ5ZFx+rstGHacgHDGKqRkz0oNNX4W1q0lS7ittRWYY4M9aDFvr/pbM8DdVlWilckVGH1TbDQItfWvlPkIMB31QFmlgKw3j0Dl/x14Uz+tDhTrQcEXOqO3O70AgXLrxpW0GRixXUHxCUmudMhPE53wahi1krKuzycr0MZaecP83rL3F+BSdJKe4lERgq9a2B+reqkZtMxyFrnQHBnONLANyWC5qXqBC2Bvfzjy1e4LfDJAkzHzb5Mef+W0fSEOeM0OBxLQLR18HuU6Y8OsvOmf4PgeTAm5HI5ByfUIXjFjj60JvSomw0gxcl/ORAmMDTalix8m9vA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zW5yl2J3lQxPvQobXMkCVXGnUVI2ERyUCI1kVXq4/Lc=;
 b=Me1w5pSEgxX0IuJ7lWPPBMXdSTrXRK5YRbbJHRTmE76ZJRM4GE4WhwP1cJZhdQL5b6ReCl1SKyT0j6aIX0U8FeUGukYVWlPTk+LePRfCA1e9LuE4TckHPfW23q93wz2KSZmbKEjO78oa7wF8CXSZlLL/WAAOjmNJRpa+Sa0QbyiTmXcF50Hu9XT3sL4XxrGBCfYRhTZRMqVLpoo4GkO7lEliNQRrkQJZYUi6ZAWmX+ClQ/e7vm9f8sWGRtx+q1XJxL40K+LJQwaxjh/kFf+sWHdVeu8/tVAy7iMJwgyqXfagkXDRIzHHmGdh4L7aEKqnPZD3DYNZSGyPlE8XfKfzRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by SA2PR03MB5689.namprd03.prod.outlook.com (2603:10b6:806:119::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 11:55:31 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 11:55:31 +0000
Date: Wed, 16 Dec 2026 12:55:28 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, linux-sound@vger.kernel.org
Subject: Re: [PATCH 09/26] ASoC: soc-card: add soc_card_to_dapm_stats()
Message-ID: <ayJ73RSkqQ-bPsxI@analog.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87ik0tzwi9.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <87ik0tzwi9.wl-kuninori.morimoto.gx@renesas.com>
X-ClientProxiedBy: AS4P189CA0015.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:20b:5d7::19) To BN9PR03MB5977.namprd03.prod.outlook.com
 (2603:10b6:408:132::11)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|SA2PR03MB5689:EE_
X-MS-Office365-Filtering-Correlation-Id: 8ad7dd98-3ce0-4227-401d-08df5b6b7c5b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|4143699003|56012099006|11063799006|22082099003|18002099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	odhSKKLnSNwVDXTfzx/eOSNjclWHTzBRttt1od0GS7h5NXcKs1VFH9fpkbddMf0dB9tF+ksm7SZEfAZzcb5empx7YnKvt0TvyUpSgbu8FFJvR+op1evKTujly3Uz3lD1RKmEyH4J5FRpS6nQPUOwE0nXeBp918hBK+Nvj0LWfK5jJMkaKx3pmhCMZDQGz+fYj0QTxzgGQbftJRThnaQM/MryJcWwNrrI0+6WUHdn975XlLrJWM1bLeokMQ8Nfr/2OJ89W5utnIGX0+hAYZKzoAhgjgyE10a9Fu2u1cSkr51edSHRc6UITiMofU15Ujy4GsvTsdH6iYf3Q2230NAiqbszLQclH0ZaZaMWgPxlYg4rSS8Gep3ZZfjy1kxOjQ4dtDuCyBGoV9GLdWqxfrAU45K489lmPr+R/cqnHt8rz7LEN+GzDcXErRQs9DOskUVfWlaBWM/Cmgs7Upz6YmC7MQKPVIFLnOxSzZPVuEKjjRWsWE4fiteHhLYkVqb0UUQ9IfCdASbO9a0lx/HPKa/3H/1boTpk4of1F0XKs6/ODnVZgRFw2CQ7RKRU4pfUzV4kSbzeQinzOiccf1uMe+v/ZRMEmRXNGQaRkxTcW3bcWVHDvnxitz4ex67OvE8TBe3YHWasgAtYbrI3aCisqv5oXFC2aqaDcBqo0t+Zb4NljvU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003)(261009223027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZnJqcDJmRVpRS1hxeWh4WmY5UlZESUdOcURjdFhZT1JUQVl1RitQeXhlNkZp?=
 =?utf-8?B?V2laY1VDOGJKSWYyUEVIL3NsRWJveWhpdkpWdUZrKy90Wk1Bb21ydE01SE5s?=
 =?utf-8?B?TVlCaFY3Ums2ZTl5eE9jS0tjemg3VmxLd1pWMVB2WHJ2V202b1J6eXB6LzV1?=
 =?utf-8?B?UW41empXRFZkQnN6ZzEyUlpiUVVmRkVBZnM2c3pSeHZLd1o0ZjQ0Vk92a0RB?=
 =?utf-8?B?akZxRWFkRmJSWG1COTduTjVNYi9iSjUrVzJSS1Q4TTMyclQzZkcxRTJ6Ykor?=
 =?utf-8?B?QUZ3eUQzZUJoVmQ0UUJteExRQ005ZVc0a0hWZ3Arek5pRCtUZmdLWkwvM0tV?=
 =?utf-8?B?aEpxSlB6elJ5azBlV3EvTG9LWHBGd0NBcGk2cm1oaHlEakVxcXlNbUJGeHM4?=
 =?utf-8?B?ekhXdm5TMzE4d1BTV1A5aGFKRWh4TG9pNEhSeFlZd1hkY0xJZ29LaVpCMkZy?=
 =?utf-8?B?am1nallBMng5TzByeTdCcFdjd2djOFVjQlVoRUUvR3FOZTUxM3IvN1I3U1FR?=
 =?utf-8?B?bE0wbUhFRWVNSWNKeTJwN0JIZW1VUGI2NnJtdU14ZUh2eGFqOFBJWkxVallK?=
 =?utf-8?B?MEFYa0NMK0tZeHpGZS9jSlhYeVZ2NmtVYXZrL0NKaUVtNjJRUHNjd0RDZnRo?=
 =?utf-8?B?bzQ5TzJKQXg1dWlJUVNKRDJNY1B6aWU5c3gwK0wyd3hFVmt4c3dzeWZGS0lY?=
 =?utf-8?B?R0xPN2dHczdhZHV4cmZ0VE4xQ2RTLzZKTFljUndjbUR5MWZkREdhWXdzT2E5?=
 =?utf-8?B?aFlLUnFWSjRidm1pQzBKU0lYRkFNVUNUNU04R2IxN2UwZVZUN1EvNTZ2T3dP?=
 =?utf-8?B?cTNzcWFtd1QzYlUwR2RUeENMUWlyWnR3MlZGamlYSFJPV1Vka01BSTEzbWVB?=
 =?utf-8?B?SkJvV0FuanNrRFE1NEdpVGxtU3RDZE4rNlRDSGRPMWtTNUdBcllUUjg3VjlV?=
 =?utf-8?B?V2o2MCtCcitaSUlMcVZaaGFnbDd3U0tFRlBLdnJEMHJlR2ZVcXFjVXEzT3lt?=
 =?utf-8?B?TElid0V2dEpST21JZFpRdUFNVUc4MjhnV1BpMm9nbFNLek5mTG5RL0xRK2pn?=
 =?utf-8?B?MFZOd2xHK0NVRDVWbTZuNXUwYnhVSXB4OTdBSUo1aDJTVXJXWnhyUy9NVmJm?=
 =?utf-8?B?NWphREY1elc2SHd1aEMyLzVJeHZCdENtS0E2b3VIVmM2Y1RxNTBhUCtFSXg4?=
 =?utf-8?B?R1pQREoxUU9SQmFKNGtPc2xmcVBIMTFFT0VpRmdwMHNUN2doUVpzcUVwR1J4?=
 =?utf-8?B?K1NzZEJGTnBueCtNK0VRelpPR01UNTF3aGxaVFFKNGQrYk5CRzhwOVZLZDF3?=
 =?utf-8?B?bURIb2ZGSVZNTzVBVXNXelp2VGcycHZmY0E0T2hSZ3FKcFdycWJOaXh0YnA5?=
 =?utf-8?B?V3RzU2VjeHBPN0h4c3hTU2hhbWRORFE3ZjJUdjl6OVlHUjBTUnFOTU9KUllD?=
 =?utf-8?B?VmdIMnN4emVGRmE1WGk0SUZ6Tk1RbldzNVVJRU1paGxjcE43eXN3RjdMMWlD?=
 =?utf-8?B?OUNWV0h1WHlDNkJRMkVZMEpNN29qdlNlZk5GTnJTSWZGdHJpWUtIN1FjLzY1?=
 =?utf-8?B?elZvQ3RkS05lb0kwVDZGVENEamZxQ2plek0wZWpEYzJXQnpZRkNPRkp3c210?=
 =?utf-8?B?eTRpTkc5TWl2cU1JWU5wLy9TZUQ2ZGxqSFlzQVhFenJueFZGcGFxdnRYZ0hz?=
 =?utf-8?B?Qzhseko0cjhXUGwrZlRWTm5HWm01M2h1dnFOeEhZa0JBSXVBeHN0aHR3dWNS?=
 =?utf-8?B?dWZHeGR6WjFoN2cyVVQ4ejJxakJPN0FncitLQk1WYmx1bVZ6R0N0TkFLcmMw?=
 =?utf-8?B?MDZnVEhKVkpUaVlmYkpEeW0xZkZHdklRWTNkUkxxdm5PSHE4VXpvY0Nvb0l2?=
 =?utf-8?B?WHdXWmRXSTRvRUNTWStrbWRZMjN1bFZHN2NmbkdqNHFOcmIyRHV5Y2NJOEI2?=
 =?utf-8?B?RkRDMjRzdjljaUpHcUNhNVFXemNDRVU0L0hITGE1TDhRVVEyY1JmeHh5aXQy?=
 =?utf-8?B?QTlDcy83QkJCTGNFM2dJaDk4c1V2ODR4dmZKMTJVaW5rMHNhZU5mYTBVNFdy?=
 =?utf-8?B?KzVDQzljQlJSa0kwT0JPZFYwK0RBYmQyTERLNXUxYW50ZW56NTVoazFEK3Bj?=
 =?utf-8?B?ZWF0Y2tUN1R1UGJoVytHeFRUOXo0Q1VHNXhicy9zbjRMN0pJQ0Njek9seEpU?=
 =?utf-8?B?M0laSW15NVp2bnRzMDFoYmZOVld0UlcrSGVLWUswMUFxVUUySk5Nd1ZBSzRn?=
 =?utf-8?B?dzlQTi83aFlFNXV5VXZYZmVoVUQxYU5LbFE4TkFTVTY5QkZoalpTelhaY2Rm?=
 =?utf-8?B?R25OR1A0YXQwOU9CaVN1WXYvdE9NTTI4MjRPeUtsd2VqbFZxZ3dOUT09?=
X-Exchange-RoutingPolicyChecked:
	EiVLioTIZIyUwuIKrbdjXer51oMAliNMn0Q80msv4c57RqTxS+9wZlkPyOyhhsKAXhI3ILAMz4oQPT+4niKYhBPbdD/81wzI5RmhFlUb2y/Qak91OSuEYMg2MvwGcfBhSXBtZ2dojQOozSJHhbCtLQyplJ71+qcsOmExL66L1jqRZckZX6mPQbJ5KTzSCo3yzvp80KHhFGzfv3B4bbjJkqGpUpsufFqXYLmuxfi8L7A02roeggbcmdgmkVz67DmJnizeaV6hNm+wTI2jULFFqObOaQdAaSD5nAlBu4bPUNFBFpdj0WmTpqZzYZm1eRQuxqjUTtwdEgry8/cfiHDM5A==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ad7dd98-3ce0-4227-401d-08df5b6b7c5b
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 11:55:31.6631
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WdaHXpBFRqH6CeGV0xP8YRVyn1mf8YCF3PJv+6a55K6Ybn9VIqx3eAvdwaz75Fx/X0ulCl3Altw/kAw9DAO9Uh55cHfTBKuXTThYLvxPhh0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR03MB5689
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX1ybR72Nqbpug
 hEYxfInf8YGFhFPhp2CO/rmGVq1aR6RiuV8uMuEBcG0ONrKTkiiDvmYDU58LQBH/oO64XipThdh
 kTXZouJgg5eC0mBuNad5Bg9zXno6wLD5JbCJzGnGd2VppXd4GhfG
X-Proofpoint-GUID: 9Mgu7gkV7aUAi-WSwEc7R30KdBAIDb8p
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX+oOrx2rAJeSH
 yjoLAabMggTjrsUcSCGArar6gCMeaswNYymQFz23OFUj5a09DA1AtwpUwM+DM9hh9zCRI9c2AKi
 1luEejtF+/6XlEg/hEgxsG2yM7hkD2B6WODhBiyNaSSuc4uh00QLeHEG04+m4qSNlT2xAuy6bi9
 xzZcRVSu+66Ms7VfD5zjSeKB7fsNAW4TpNgvQAPWKNiQqwAQTYf16FTgU/6lU//BbcWD/Z/Zcfs
 YxJTMH/I7yLswx/4tfW594YPCXhXCHtH5JqNMtV0nRMkKHScHxFy7u0hGUfqewX6AfxMNGQAEx/
 lwhiTtBTmQh/xxdOpelrlD5k5uFWpG0qLC/fQioSWwkaQyG0AXuqmJMzYjlaY5BZo3qKQWqAR9T
 pSxAamyKKulUqycScLdyoJ4UHy6TEBOi02/SFXDNROmxc0J5qXRZ4het9SqE3c3BX7OX7+pr+SX
 XVnXVqruusHr9+u/HQg==
X-Authority-Analysis: v=2.4 cv=CbOdd7rl c=1 sm=1 tr=0 ts=6b227c37 cx=c_pps
 a=gloqVtDXM1sObRb+4R+w3g==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=_jAD5XSDOtq9-5Nde2OG:22
 a=riZ2eYL8ok_8hgkOWOcA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: 9Mgu7gkV7aUAi-WSwEc7R30KdBAIDb8p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 malwarescore=0
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On Wed, Dec 16, 2026 at 04:21:03AM +0000, Kuninori Morimoto wrote:
> struct snd_soc_card will be capsuled soon, its member will not be
> able to access from non soc-card.c.
> 
> Adds soc_card_to_dapm_stats()

Typo? Should be:

   snd_^^^^^^^^^^^^^^^^^^^^^^() ?

[...]

> +struct snd_soc_dapm_stats *snd_soc_card_to_dapm_stats(struct snd_soc_card *card);

[...]

> +struct snd_soc_dapm_stats *snd_soc_card_to_dapm_stats(struct snd_soc_card *card)
> +{
> +	return &card->dapm_stats;
> +}
> +
