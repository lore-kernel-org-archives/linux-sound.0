Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797345679;
	b=Y+5eXgqvrDw82a9F4aN25oYblVOcnc/SHmSSuyipYD+quy+jA8kmMyVQCmqKABWOtbyf
	 TkmVoorG0WaXMbpfbGl6pM31/8xtC2EWt5mq5CKLfNCQTyI2VFgFV/qXzIl/z2Ved0MWv
	 ExAQwqtXJqZXDLOnfoQPPJCz3pZoWze7MUy87MUltfolDy7wmzw1oBgTkOyxEbgrRYLeZ
	 u8bfpqF/6gwx2gUoi3j8QnyESuwBIT2koHTjBLFBEdDll0ffYHQPRMf4x+Y4EuUep6mcW
	 SSEj8SrhsxcHtO3wAbnA9eoMfNXjH7NY3AKdw9+0f/iql2UlhbbmeXpu5Amse3Pi7Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345679;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=g8962nAyo2HHkEL9G8ZmPxGb8oTLgqeY+cRDBNfJyec=;
	b=WlxFgzmTtWFLrawEjmrJMR0zlAgsLG2VeWuP3pDD/a8ZjMt6NacSzaYfU8Em7kLe61Gb
	 jIIWHauDzbOEL8P83j6RUwZVwIV00hYb2H6QUJC4YL2iXfuwVAjNzxJWqHSrC4Ovuzo0q
	 +1OJgk2Y24CZ3PtwLVvyVE84NxMJl9kvvJzDhlgDnyMBMCe7RjrLHLBzvUi5Qb6/GXYtI
	 d4p6Eb3q/v24P6O9CgmuAVqkr2ZWXZbD4ttGFAXZjZseH2tB//TV6w/CM0qJZzPoEE10/
	 WB5D+jGLy+eb4q24qoVWOOsTJoCIX4nua4+DZI2VSl16bBLtZlMwlA6GJ6M0gkZdL+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xQB4dmoc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.35
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012035.outbound.protection.outlook.com [52.101.53.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD157606A31F;
	Tue, 15 Dec 2026 14:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD157606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xQB4dmoc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mUSr014Dsq0IzJRAjaQDwdznV+E0dtdjzA7tfcryhJKFOD9so/1qkf6yCRPxEFLgvZZJ4OOnqfj0u8nHaj8A+mDEtfNsbPkjj6qTTVsdJQoXZ6CHWbH2oajIhN+BoFd5O77lm3ixTmYdowHqiK2AHm7O7LTeMMYD2AodVpjxgJjB6BnYCTwiibOT1Zu5Ffhq8f2rmW5RgAXRDyEsD0vForyC9u17+ZO0CEqh9QgXnMUHD361e/IxP5lpBS59+ML/b7/BDY0KXp8cd4l5FfMpLrfHqF7J20TDl4hBa4zqgKogReNG2DnpY9f4wac2g29T0wNDd12C0gSfYFjSOsxkXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=g8962nAyo2HHkEL9G8ZmPxGb8oTLgqeY+cRDBNfJyec=;
 b=tmse2Gz7lp6JUkgIaJEN9S+2KoCXASuYM/cGRP3tfRVFtQTEbAqJfXphgbzQfl2jnShIUDNG/ARHJxqj4NXlKjTJKfvMjUeoUKdm3SZqmz/U+pQsZ82PwiulT6+XldpkapIVaVqOcc8KhNshx88MadvviSzOTNrcNWDWLFqeQ5NNUXRW8lsrpRvnumUsOf+DC+CReD3op4NkGlfZLWk7xf15Tkr5s9FmKz3kC9Za6NHMWiyWJ600ug97YeMCrSK6x9uPzzQvTax9tgr+1EY+NTedvSEz2rjr61+nc4oZp0JvNNM2yEoWmUDZ+6XwBfGP2fhpgtYWTWHVPXPOVXsq6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=g8962nAyo2HHkEL9G8ZmPxGb8oTLgqeY+cRDBNfJyec=;
 b=xQB4dmoc2IghMGSnX04MwVE+JaKYFF43yJ0kCI76meBOTNE/1oHMSFWS2zX3cWXDhZ8pvuXsa4ocmPdjrKoJiZkIIY1qJMK9uMQ0rII8mS+WxyZ40RFpI6k/b7enH9I34vMQTEmcmGsh7Ffmc8R1s4CFcPIoxft99t13t7dLNls=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by SJ2PR12MB9139.namprd12.prod.outlook.com (2603:10b6:a03:564::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 14:41:11 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 14:41:11 +0000
Message-ID: <e2a8ab8a-09b9-4898-baa9-aa54bc21bd54@amd.com>
Date: Tue, 15 Dec 2026 20:09:39 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 10/24] soundwire: amd: cache ping slave status to avoid
 spurious disconnect on timeout
To: "Liao, Bard" <bard.liao@intel.com>, "vkoul@kernel.org" <vkoul@kernel.org>
Cc: "yung-chuan.liao@linux.intel.com" <yung-chuan.liao@linux.intel.com>,
 "pierre-louis.bossart@linux.dev" <pierre-louis.bossart@linux.dev>,
 "Basavaraj.Hiregoudar@amd.com" <Basavaraj.Hiregoudar@amd.com>,
 "Sunil-kumar.Dommati@amd.com" <Sunil-kumar.Dommati@amd.com>,
 "venkataprasad.potturu@amd.com" <venkataprasad.potturu@amd.com>,
 "Syed.SabaKareem@amd.com" <Syed.SabaKareem@amd.com>,
 "Mario.Limonciello@amd.com" <Mario.Limonciello@amd.com>,
 "Richard.Gong@amd.com" <Richard.Gong@amd.com>,
 "Poojitha.N@amd.com" <Poojitha.N@amd.com>, "lee@kernel.org"
 <lee@kernel.org>, "linux-sound@vger.kernel.org"
 <linux-sound@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "Harsora, Deep" <Deep.Harsora@Dell.com>
References: <20261124085033.682755-1-Vijendar.Mukunda@amd.com>
 <20261124085033.682755-11-Vijendar.Mukunda@amd.com>
 <SJ2PR11MB84246FF6551B8809E6FE43EFFF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <SJ2PR11MB84246FF6551B8809E6FE43EFFF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0337.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21f::13) To CY5PR12MB6252.namprd12.prod.outlook.com
 (2603:10b6:930:20::17)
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|SJ2PR12MB9139:EE_
X-MS-Office365-Filtering-Correlation-Id: 0a554acf-ae9a-4b99-9172-08df5ab97611
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|4143699003|56012099006|11063799006|6133799003|3023799007|18002099003|22082099003|261022115727099003|261022105027099003|261022113327099003|261028144727099003|261026130827099003|261026135527099003|261026121527099003|261021130227099003|261021135927099003|261021121427099003|261021133027099003|261021123027099003|261102123227099003|261022075727099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Hz561HUHvAPgPVyORX7FoMvOVVQwlsQ6vck8hKS0qPuWapRaqYALQzLKpygCWoplGRggMGK50njLS1U4TZyhXbyE6IEvz/irL2vxqtbj66+QoxI/EgIlZU8ZPm4/jnWk9R8RDz+m9b2izv6sgw0t7GbREXcD6V/V2B+3P+I+cH55pg7RQcF+PRIIAFQpsSKw4YpOlIJd6z8wt7Wo9xDFsgIAksQnbnTu6dbcbPTz9+cBgUhM24mtcrxHrMPFJxkWQhxy3+nknw0IETer3Jn95QJ1kGExXY4RYKfTdc8fafzfAw6HVQEfR0GXPkSnrrs6ZMEasadH7qGuNgqj2zjyPHyv0d/ceg6MB9OhXWbqJMeUd4M2uIzxDxF1h3IjfsYWz6bzIrwBbdaU7Dv/LhSMfJkpVIGW7TzojRcQP7ZZwM48f1+JUaV47mxO3rXvJiWoZ1n7skvkc/bblvp7K0vvoW++9NQpyKy7rYs/HS2ZfYhfDd+COJVCQTmNVr3hsuAdzCUeMMeZ4i0xc5limq5QJ2Wg4OsodX91gsDD7NrgFIxr5s8gDTglOy1AkkG/A0S2j2MhVNPhQloE7O76AfCIK5NaQN5pj7AzudUSKJ5S1xI4hguCEslnELopxJmr4OX2lEbknN/ebsuXQLcvK7zJy+q8J6NTF1k2zWQmKzL1J4I=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(4143699003)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261022115727099003)(261022105027099003)(261022113327099003)(261028144727099003)(261026130827099003)(261026135527099003)(261026121527099003)(261021130227099003)(261021135927099003)(261021121427099003)(261021133027099003)(261021123027099003)(261102123227099003)(261022075727099003)(261009223027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TW55N3pjSGtXVTMySyttU2NvUERTaVdka0V4Z0xjenNMUDY2ZlZFOHl4VjJz?=
 =?utf-8?B?R2tRM21PRkZLTkd2dUlDbUdUeXJzaWNjNDA2OTQ5SFA1UkxKN2J2Q3hPamVS?=
 =?utf-8?B?dnZWZTdkRzBZVU5kRkU5ZXRCdDM2NWhQQ1hvNXliTzFtU3NEWjU2cHo3V1RW?=
 =?utf-8?B?OEVUNWhKUVRRZHpsemJBbTVaMTEzTnc1VnBLZ1NhSW0rMWhDOWVyQ04wa3BD?=
 =?utf-8?B?T3BHVWlvUXptVThqQjVXc0pEZXAwVXVHNTZodXdoRzdDeFd6Ty80Tk5vNGRx?=
 =?utf-8?B?V2N5SXBnNHQ2RlYvM01yRFJPbEFGWXdCVnVZNGExRHlHQ2Rqd3k0MTdhVXZH?=
 =?utf-8?B?OEVaRnFBdEY3SnY1eDl6QUVWd0svU25XVzBQdFU0a0tIMHh1UXFkQk1mZjdK?=
 =?utf-8?B?VC9sZTZaenhaeVIvbXkzcjNUZUgyTHUvOEtLSVVpemo0OUpqZzNEdFdoTllk?=
 =?utf-8?B?c2RzNlgwT1ZDUXRRZWVEYWdHcVNKYVl1TDlhN3VWcDU3V0ZWK0w5SnJ0aEwx?=
 =?utf-8?B?T1BmRjVXL1kvTGFxd2VlU3hJZTNXbVVLWFd3QnlpcXlIZjE5KzQwTjRjdTNO?=
 =?utf-8?B?QWJzbnR2ZmZiTnNVWjR5U3JTZlQ2VlpFYjJDV3ZhaGtHZ0tYb2R2OC8yTHhD?=
 =?utf-8?B?MHNNaFRyM2U5N1dWcnNjT3FQblFMSzVpRGRrTVloNU40WElaUG9HNHZYbEVQ?=
 =?utf-8?B?VDZCR2ZlRW5oRjEyZ2pkenpzUmVic3BOYU9DampHVG1IOUlXd0tuSDVob0tu?=
 =?utf-8?B?N1l4VHp2dmpNcnZtQXdTczhCL1htdWpQYmRDRlh0NzVqQzlTOTdINk9OMjg1?=
 =?utf-8?B?QldGdGtYeUdGOEJUTi9qaUQxQlN4ZHJqRHZTanF0eVZvVXpvdzZqMldTSjlB?=
 =?utf-8?B?RzZSbExqeGo0RHY0R1l4MjVRb2hsQ25aUU90YVByZmVaWS9sWlVzeHNlRHRH?=
 =?utf-8?B?eVJDMllZdWw1YXoxaTNBVU9TRjRDdkNLNTF5REMyVFA3cVhyS2pqWE9wM1l5?=
 =?utf-8?B?OFVzV1Y5djI0d3VQMm51c05ZZml3aFdialBhWnpCejRTc3hOOWl0NHMxY0o3?=
 =?utf-8?B?aGZFeDlzVzF3RXU4L29ZYXRzdWFtTkN0Ujh1RFVJMVlscC9rUDlFQUlndnM2?=
 =?utf-8?B?QlFmcExEQm5jOWNnRzFYR3p1VVBZS2JnSE84SUxiRS8wbG5TR3Fna2pLZkxL?=
 =?utf-8?B?endvN2xpb0xoMHBTSHhDWnRmaVlCdm4xdkJpYmdBUDljUStiY3lmcEwrWjds?=
 =?utf-8?B?aHNNQkN4QkVlRW5nc28rdWJPOFRUMDIya1lBMm8xUlhqT2xvVHg0YnVocGJI?=
 =?utf-8?B?TGRzRmtqd3JQNEtESUxXTFhQdlM0YXl4Ly9tMGpScUZzcDdVK3dzTmNNNzlH?=
 =?utf-8?B?d3JZQXpBcnFLWXdPaFo0RkZvcG9wZ1FSNEE5VUVoSGxYWEJMdkJ4c09rRVVw?=
 =?utf-8?B?NFRtelErV0tjeVlIWXRQZmRzRjVJb2JFMThmUmRXdGFuT3pqVTFKc28zRHIy?=
 =?utf-8?B?OWdsNGZMeENqK290NzVtT2hBdGdFWjNFMU0rZjQxdURrdUJ3N3Bza3hsMTVB?=
 =?utf-8?B?eXhOdmllVjRMOFFlbmxrMVEwVks1d3A2YmZSMTZkMjZNUS9ucE9OVGtvZTAz?=
 =?utf-8?B?WjdBWGVWZ2Myd3NpNE00N0k5Um9nWVZwMDB5NGl1aWNQTFREL0J2ajBOSGF0?=
 =?utf-8?B?RFU5UW9NQ3lReXF3eTNQc2RGVEVPYll6dFFUSitBcVJsN3ZSVTIwS1FRV1ZT?=
 =?utf-8?B?cVFEOHdBankyTHNYK1VjK1pOY1llNnZzZndkNHBZei9mS2I1bnFPbUdwQU5O?=
 =?utf-8?B?RXYvWGxRbndIbmZIK2dhVFZaSGVmSUd0dlp2R2tKSFlYVHRsS2prcWVNQ3Fj?=
 =?utf-8?B?N3B5QjMvUVFUS2kzemsxMUJUZW9pWENlQTVkWHYyYnpnS0dqb1loeTRXMVRU?=
 =?utf-8?B?UnNFdklWVVZhV0dvemplblY5YUJMbUgvK3BGUHRxQit0dWNWZkZWNFd2dnI4?=
 =?utf-8?B?RFVuRnVMUzZSd3paWWpiUDBYbi9OQUI2cWMyZmxQeXJ3Z2xMY2IrRnA2cW1x?=
 =?utf-8?B?aFlyZEhJTFBOMXNQZW1BSWNhWm83eGlwOEF6eFhsT0s0SzU0aHpYQjNjSi8x?=
 =?utf-8?B?bDBnUXlDRVY5bitsSVlUR0pSbUlBVXIvY2RKY3FJM2g1bkNtQkVHcXNOOEgr?=
 =?utf-8?B?MkhUV0NYNVEzdXJvaHlpT0dkb3VBRUdUdW9QUTA3akN5OEcwczI5QTdQYk5r?=
 =?utf-8?B?bWdHZGZDTmpGeEdia3Yya3E1Z2orbWxpUU8zaUk5QlpEa25PdnJnb0dzMzBw?=
 =?utf-8?B?OW8zUVBqQ3pwUm9FQUY2blU5RFAwcTFscDB3andIU0E3bm9BbnlJUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0a554acf-ae9a-4b99-9172-08df5ab97611
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:41:10.9468
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 87lf6Wg7JdZYPKtxqS/PJa2mO9ygE9KoemEie7EKcsJi2RHIs4ab+dTQjI1nkRolNj5Z7VM4o0t2+J3DFVdftw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB9139



On 12/15/26 18:21, Liao, Bard wrote:
> [Some people who received this message don't often get email from bard.liao@intel.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
>> -----Original Message-----
>> From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>> Sent: Tuesday, November 24, 2026 4:48 PM
>> To: vkoul@kernel.org
>> Cc: yung-chuan.liao@linux.intel.com; pierre-louis.bossart@linux.dev;
>> Basavaraj.Hiregoudar@amd.com; Sunil-kumar.Dommati@amd.com;
>> venkataprasad.potturu@amd.com; Syed.SabaKareem@amd.com;
>> Mario.Limonciello@amd.com; Richard.Gong@amd.com; Poojitha.N@amd.com;
>> lee@kernel.org; linux-sound@vger.kernel.org; linux-kernel@vger.kernel.org;
>> Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>> Subject: [PATCH v9 10/24] soundwire: amd: cache ping slave status to avoid
>> spurious disconnect on timeout
>>
>> amd_sdw_read_ping_status() returned 0 on a PING command timeout.
>> This was indistinguishable from a valid "no peripherals attached"
>> response, causing sdw_show_ping_status() to log a spurious disconnect
>> warning even when devices were actually present.
>>
>> Add ping_slave_stat to struct amd_sdw_manager to cache the slave_stat
>> from the last successful ping response. On timeout, the cached value is
>> returned instead of 0, so sdw_show_ping_status() sees the last known
>> good state. The timeout itself is still reported via
>> dev_err() - the cache does not suppress the error.
> The only user of .read_ping_status is sdw_show_ping_status(). Codec
> drivers call it when they time out waiting for the Peripheral
> initialization, to report what is actually seen on the bus at that
> point. Returning the last known good value on a PING timeout makes it
> print a valid looking status that is not current, which hides the
> problem this helper is meant to expose.
>
> If the manager cannot even get a PING response, I don't think "no
> peripherals attached" is a spurious warning, it is a reasonable
> summary of the situation. I'd prefer to keep returning 0 on timeout.
> In any case, this changes a debug message only and doesn't fix a
> functional bug, so I don't think it needs a Fixes tag.
The specific scenario this patch addresses is AMD_SDW_CLK_STOP_MODE.
In this mode the SoundWire clock is stopped but peripherals remain
attached and retain their register state.  PING commands time out
because the bus clock is off, not because peripherals are absent.
The cached value from before the clock stop accurately represents the
current topology — the peripherals have not left the bus.  In this
context "no peripherals attached" is a spurious warning, not a
reasonable summary of the situation.

The concern about returning stale data is addressed for POWER_OFF_MODE.
In that path the bus is fully torn down and peripherals lose all state;
the patch explicitly resets ping_slave_stat to U32_MAX before any
failable resume step, so a timeout there correctly returns 0.  The
cache is preserved only across CLK_STOP_MODE where the topology is
unchanged.

The timeout is not suppressed; dev_err() still fires for the PING
failure.  The reader sees both messages — the timeout and the last
known peripheral state — which together give a clearer picture than
"PING timed out" followed by "no peripherals attached" when peripherals
have never left the bus.

Acknowledged on the Fixes tag — will drop it in the next revision.
>> ping_slave_stat is initialised to U32_MAX in probe and reset to
>> U32_MAX under msg_lock before any failable step in the POWER_OFF_MODE
>> resume path, so a partially-failed resume cannot leave stale
>> pre-suspend data behind for a subsequent ping timeout to report.
>>
>> Fixes: d8f48fbdfd9a ("soundwire: amd: Add support for AMD Manager driver")
>> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>> ---
>>   drivers/soundwire/amd_manager.c   | 18 +++++++++++++++++-
>>   include/linux/soundwire/sdw_amd.h |  4 ++++
>>   2 files changed, 21 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/soundwire/amd_manager.c
>> b/drivers/soundwire/amd_manager.c
>> index 18ddd489ad13..7b1aa2a87a32 100644
>> --- a/drivers/soundwire/amd_manager.c
>> +++ b/drivers/soundwire/amd_manager.c
>> @@ -549,6 +549,9 @@ static void
>> amd_sdw_read_and_process_ping_status(struct amd_sdw_manager *amd_man
>>                mutex_unlock(&amd_manager->bus.msg_lock);
>>                return;
>>        }
>> +     amd_manager->ping_slave_stat =
>> +             FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_0_3, response) |
>> +             (FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_4_11, response) <<
>> 8);
>>        mutex_unlock(&amd_manager->bus.msg_lock);
>>        amd_sdw_process_ping_status(response, amd_manager);
>>   }
>> @@ -560,11 +563,12 @@ static u32 amd_sdw_read_ping_status(struct sdw_bus
>> *bus)
>>        u32 slave_stat;
>>
>>        if (amd_sdw_send_cmd_get_resp(amd_manager, 0, 0, &response))
>> -             return 0;
>> +             return amd_manager->ping_slave_stat == U32_MAX ? 0 :
>> amd_manager->ping_slave_stat;
>>        /* slave status from ping response */
>>        slave_stat = FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_0_3, response);
>>        slave_stat |= FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_4_11, response)
>> << 8;
>>        dev_dbg(amd_manager->dev, "slave_stat:0x%x\n", slave_stat);
>> +     amd_manager->ping_slave_stat = slave_stat;
>>        return slave_stat;
>>   }
>>
>> @@ -1182,6 +1186,7 @@ static int amd_sdw_manager_probe(struct
>> platform_device *pdev)
>>                dev_err(dev, "mmio not found\n");
>>                return -ENOMEM;
>>        }
>> +     amd_manager->ping_slave_stat = U32_MAX;
>>        amd_manager->instance = pdata->instance;
>>        amd_manager->mmio = amd_manager->acp_mmio +
>>                            (amd_manager->instance *
>> SDW_MANAGER_REG_OFFSET);
>> @@ -1534,6 +1539,17 @@ static int __maybe_unused
>> amd_resume_runtime(struct device *dev)
>>                        amd_sdw_oe_ctrl(amd_manager, true);
>>                }
>>                writel(0x00, amd_manager->acp_mmio +
>> ACP_SW_WAKE_EN(amd_manager->instance));
>> +             /*
>> +              * POWER_OFF_MODE tears the bus down completely;
>> invalidate the
>> +              * cached ping status before any failable step so that a
>> +              * partially-failed resume leaves the first post-resume ping
>> +              * timeout returning 0 rather than stale pre-suspend data.
>> +              * CLK_STOP_MODE leaves peripherals attached, so the cache
>> +              * remains valid there.
>> +              */
>> +             mutex_lock(&amd_manager->bus.msg_lock);
>> +             amd_manager->ping_slave_stat = U32_MAX;
>> +             mutex_unlock(&amd_manager->bus.msg_lock);
>>                if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
>>                        ret = amd_sdw_host_wake_enable(amd_manager,
>> false);
>>                        if (ret)
>> diff --git a/include/linux/soundwire/sdw_amd.h
>> b/include/linux/soundwire/sdw_amd.h
>> index c8bd8e1a4771..bf97c790c669 100644
>> --- a/include/linux/soundwire/sdw_amd.h
>> +++ b/include/linux/soundwire/sdw_amd.h
>> @@ -82,6 +82,9 @@ struct sdw_amd_dai_runtime {
>>    *   only OE was disabled; in the latter case amd_resume_runtime() restores
>>    *   OE only, leaving keeper and schmen untouched.
>>    * @power_mode_mask: flag interprets amd SoundWire manager power mode
>> + * @ping_slave_stat: cached slave status from the last ping
>> + *                transaction that returned a response;
>> + *                initialised to U32_MAX ("no valid reading yet")
>>    * @dai_runtime_array: dai runtime array
>>    */
>>   struct amd_sdw_manager {
>> @@ -111,6 +114,7 @@ struct amd_sdw_manager {
>>        u32 wake_en_mask;
>>        u32 power_mode_mask;
>>        u32 acp_rev;
>> +     u32 ping_slave_stat;
>>        bool clk_stopped;
>>        bool pad_fully_torn_down;
>>
>> --
>> 2.53.0
>>

