Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797422554;
	b=p4iZra7mhL0cEzybkFSYRFJ1fG9jCY8T+ZX/lFWfR5RAu+Ft8wLSXMXQVmCkfse4ptmW
	 qgF2YTCsnwZ4WXvv3BtniJioj4vWmBh71UnT/jJToiRNG2epGVv1CY3E/G6hKgMlZTVBv
	 2gmdJqnKtW6z/rAPLa9pen5Gy8nnUMHT1tqrN4zZ409QkyaIu5+76JUL26xNR0nlVK5DC
	 2A0E+Kwtt5V9MTvNubmc/R2itJZFMt0A3VjynxnDW17MjsxqpffV9/e0bF/IBqzFc/et5
	 9ZOQKu/s9EGlody7IjxSd2ttxRIXf56kQRMODL9rZa5/9AHDr8CrQrg7dfgYGQxwVAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422554;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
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
	bh=yoEyp95lHSX0u/Xas1Ch/fn46dt8LLRq6rZFEhfL594=;
	b=fR53qFjEaxRpOL2v6UsR67RUR6VS5PBs00hHeaNkV2hg3I1H5Z5zcZySKr8Gsrkes0I/
	 pG9swnZj7AsbjVagQgmuVFjXHrJJ0y30elxLHUxrAW0li+01NgKACvimhw11Rb44Fqg8g
	 pAqd4OnBcnhbxmTCaUpCvgP9+LR6M+IIEIVJ6EQk6LvrkAnaOlAyJZOhglh/fFuhb4tN1
	 +MuwCowTNuD9fEDo6eaSePHUJ4M8jfyd2SLG+qMvy1VJ08OWMbfaXD+J/MbUzDtl1C0Ai
	 FouSAmS7Pex0cL2vxLAxeVJZXtBYBpaZeDiuXLfO30llJkKOfNVvk9KsgeAvoBsCD9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=fuYmJKTR;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=x6a3+La8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.139.77
Received: from mx0b-00128a01.pphosted.com (mx0b-00128a01.pphosted.com [148.163.139.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21868606A321
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 12:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21868606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=fuYmJKTR;
	dkim=pass (2048-bit key) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=x6a3+La8
Received: from pps.filterd (m0167090.ppops.net [127.0.0.1])
	by mx0b-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBd1E22214785;
	Wed, 16 Dec 2026 07:02:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	DKIM; bh=yoEyp95lHSX0u/Xas1Ch/fn46dt8LLRq6rZFEhfL594=; b=fuYmJKT
	RRolKwCMZ/EGdfel77mKJWphemX5vRD9Nt439ZKoqiFwNdvopqMICckqVZZiXhgl
	3v0UsJwyS98XOZQDa8TV/J0iJxh2TVPb7CkkKHf38EelpXqT8jpgn60b7zGrT8VK
	MVRgdsfpuryC7B3Jgl7PbufKqtdnW4tERrGMmeQyRyAT6opdAoW2F++WyDWQiMGL
	9ofqJsFHMiRD0EjBhd4OKQVDr6xwmGELBLeLP2q0EBMZw7wuCA6ea8v5yYyNVK9L
	kJHgidgVg1+bIGEMVHHriNSAozBibZQcSyxJmZcZhXs7aToOP8t4cPq6BtCy0xYo
	3w+N/nPALQE8bIw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=DKIM; bh=yoEyp
	95lHSX0u/Xas1Ch/fn46dt8LLRq6rZFEhfL594=; b=x6a3+La8EEQLrKzenCy71
	M+zPa9R16VGCr3GGCjFOs8fIWAmEue/e/MiBTQEcsyuR09cLQGKuAoWN7ZijE/N4
	N1pt40KagGaM+jileiUBibhRPjodKx5nBlaj3zXcQNCFu+6c5+8jjNmz5jZGmLau
	DYkvOztTVvf18688UrCm7ssk/wKn2ZjhSqLTp3+G+EWbFvHNOx88uTf/SmYR2pbZ
	5HR8ZaCUlKOgOx1N6zvqn1TWK1fAeuunWSVmRKPOCa39wgM5NAyU53aEQiqqLgGT
	cZtmI2YgF46fbwdWaBTUd+5tGbx5bw3yx0B3JV6C/5320TwsG/VmyPHZaUMh3vb+
	Q==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11011018.outbound.protection.outlook.com [52.101.57.18])
	by mx0b-00128a01.pphosted.com (PPS) with ESMTPS id 4jkenvu312-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:02:29 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ChE7kTaQ7uuxnaCqhrQT7DApwRphPa7hiEV+2X8UIHKhqZQ7kKbq5C3WsfJIyT3CMMnwOYYr7gRLR5iqhVvY0ELRy8ssoq9Sj7ytnFj9O5P7kokvbyFOLFC/0iU7+dZzuDMDQun2OHRTO+vk6vyS7DBpgmL1VTLUERTteD+A9Cs2ZDcsekXKUchDz4MkNgmIOelR7PWS+kHT819mfoneRQwNmTtTBgCefqCKJUGEAv4W6qG44quOhcW5Zb6KHJua4c2twUYpf01YSnDcyNakyazdQeLIWCSdzrjEUc38nGv5Y1X32US4NBpe2F/AvJauo98KhOCb/AAIe1y2jEUqeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yoEyp95lHSX0u/Xas1Ch/fn46dt8LLRq6rZFEhfL594=;
 b=FQmg/wlVFXC6gzGNuuYKPCUkJyGooPTKYm/kTnKEzLB78m5cyBK80LMJMUjgKmszMJ6DPyfaksV/F82U0Oq9G39C6pZCIuug5heME86Lkl2q8kkJ1PXRq1jZ6HxCPmnLSkAW7QN4V7ZLdh9J/yXk60+RAiGo3RkMlIFQqzwsP3Flf9RSQMaQB2eLP6b8AfRpeAI7yC/Utxv1vtV+7sj/8b9tSNqaxo1lVEXsEvCVKvH731RbyDy3CZRlWod+cHNXMojuVpmO/B8Mpbs5IEjhIJL0kGx7jISnPZFk5PRYHTWQnViUthhFD+y8wyWqfdfxQYWzmBRfNwR0DfXQe2h1hQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by SA1PR03MB6468.namprd03.prod.outlook.com (2603:10b6:806:1c3::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Wed, 16 Dec
 2026 12:02:24 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 12:02:24 +0000
Date: Wed, 16 Dec 2026 13:02:22 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, linux-sound@vger.kernel.org
Subject: Re: [PATCH 23/26] ASoC: soc-card: tidyup for_each_card_auxs()
Message-ID: <ayJ9xvYE3y6Wlq0s@analog.com>
References: <87v74tzwjs.wl-kuninori.morimoto.gx@renesas.com>
 <87y09pyhuh.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <87y09pyhuh.wl-kuninori.morimoto.gx@renesas.com>
X-ClientProxiedBy: AM9P193CA0006.EURP193.PROD.OUTLOOK.COM
 (2603:10a6:20b:21e::11) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|SA1PR03MB6468:EE_
X-MS-Office365-Filtering-Correlation-Id: 3491bc82-bd1a-4585-928c-08df5b6c729c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|366016|11063799006|4143699003|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261021123027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	5uDbT9s9WvbcF8olIb3ilCkkjWlicMmz7WnniNaXRZkUxpfA3HeR/aWV2f0dbw7YJt1wvf1V6zNZOlmo4kD+PN0f9rThP3adFhcXqL0LYHdiLnd1RWt34bTiYET3Kh1Lg+WRPWurn7TgK9tWRq9/l7kUYBp35wK4QHEkjIET6ioB+0SVgkRlwcOhlgCXqBcoYPAPQ1z0IIoJGCNacvuC4oZNpcIBgMX0GovAHXyhC2i/tie13foVQhcSYe/oTMDscQzHnCmLwZpgCGuc6YjYnlZiKtcvJWf1aqsE3jGEA8JeWp3XcdFFKqzXaW9G808FUl2jwXWLRW6HZZD/pZoUDJxfd+PW99jKNfKhNHtSMIz7CV1IhG5c03EQ3e0kBfX+mwtd4NRBAzRO77bxpk7NAv2N/ApsoFCZpB//Xc5ZAn3U1cTBwc5ziQTqjVK6b0gGOWMGARaUv/1QtNTfaudMKdN+vSp3cHH2iMMNCEy+uH1k2SELUhCz1syf63VwBGjFvURE+OsB6/JG1B+ocZxroofW5brXkiTWh6ls/DV6QaCZgM7xqjfkywrt//fZDtmo+spNCQmVRgoICRH56nHf/VDeeocoYR6dI3Kbnbt3VMi6XGVGT/JfwjvS8mcPnyWl64bfLMpeEkExkGJFUtx3/o2GootYjcNiK/pkd5lXwQk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(4143699003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?T0MwbXpPYVYyMjNHZlB4Tk5DL1NHMXY2R3doWml1YlVKbkZURk1Tdy9rMkp1?=
 =?utf-8?B?MlJmSlBwOHluWEZ0MVFsVEdsR3dhMDdNclVEaHZyT1NuL3g0bUt5dFRCMVhI?=
 =?utf-8?B?VXF0T3dsK1VzTEFiUVhNOENWSjlUK2dvT2RZOXR4Qll5OEJmTnNRYXZyRitr?=
 =?utf-8?B?ZFgwdUNnZGFZbkFidEhXeDhGZE12SnRveURPL3R3MFk2MDR6N1NyamdUUFlV?=
 =?utf-8?B?QlNnM2txTHhkejhqWUtqU0VnYmp0aDYxbFJsUyt0VXRnVmhhQ2kzRTVnYjhE?=
 =?utf-8?B?aEhTZzEvOS9sWXk3NEEwQkxrZ1ZNLzJUZTVhZ2dVaHZyaUJUeTU1L3BqSC9y?=
 =?utf-8?B?VERVYVY3S3IyZ3g2Mm5rcklBK29YcG1Tai90Ly93c2l1NG10a1VtNXZBZUx0?=
 =?utf-8?B?WkZGK1JhSWF0TGtnaitZZExoVjFwVUlkTUpVNFRsM1pkK2RoOTJxZ3lYK2Fx?=
 =?utf-8?B?UVhtZmppNVEweDFEWGpEallDQ1VaY1JFbVVadVRGeS9kaTB3bXhsYXVtcnBH?=
 =?utf-8?B?MysvdHdCL1hhUU10VnRMME1KcG9sVmZ5NnB1TzJwaXFsRGFiZ3B2OVN4STVu?=
 =?utf-8?B?aGV1VVRzQ0piL0dxSDVEd2xGcmFxS3BSdEw4bXNUSm9kYnB2ejdwRHRVeEZD?=
 =?utf-8?B?TzVRUHdLTWVac0ZTdDk1SGdjb2hmdEtVUXRvOHZGc3p3cTdKcDBldS9uMG1R?=
 =?utf-8?B?SFd2NmJCdFBCUTFYY1RIVWJWUUsrSkR0R3ZpTzBSK1hCYmRodjhJMWdob29t?=
 =?utf-8?B?ME90MHU1UnZHQnV5dUF1SGEzVEFKdkRCL0dwYklGSzRRcHNVblVlYXdNZ0FU?=
 =?utf-8?B?Q0VPVTJsaC9nMWNBTGg1TTBDbnd5N1l0Mk83a09LYkVlbGRmTU5KRXFuOHAx?=
 =?utf-8?B?OC9IVTR6QUVURmdGUXRPODlNQ0ZGTDlvQjJ3OHBMVzkrTVB6UWZHNE5WT2Fo?=
 =?utf-8?B?ZUpQZXZlbVJIQmF2ckNjbHJUOHh3V1BKeHhSTUlReGxtbDJHcmZEVzgwelc0?=
 =?utf-8?B?eHM5SGk0QzNrRkZUM0ZsSUNmZUcyaXdIWDBaWTlmRVZ3d0llcnhDOVRyWUNJ?=
 =?utf-8?B?a0pHWWpMa2U3UkFUWTRFZWdJOEZaLzRwUUtpa0dnZHBJTjdmeGJnVXV5L0hP?=
 =?utf-8?B?UzBwZVN3ODllZW1RWjRIYU9TL3FSWklHMzZFWG5XQ0IrNmhBWTJCYnJKL3lt?=
 =?utf-8?B?WlR3Q3NOSDJJUTl0YXFoL0F3bS9vK0hiZ0VZdlp3d0dwZDh0eW4rT3hlb1Rh?=
 =?utf-8?B?aEVZTmpGZEtaeWE5TlRhT0FRWENEUWhERTZvQXlmazM5T3U5bXJmWmdnTVd5?=
 =?utf-8?B?b05MdXVoV3RuM3A3NUY2amVaM0ZIQ3BJL0FIbzl2Y2p4dTI2NE1UclU2ZEJ5?=
 =?utf-8?B?MVBSN3YvQ3ZQYTV5U1ZYQ2xJWFhxU2pxejRMK3JxSnliUjgweXNlOUk4N20y?=
 =?utf-8?B?Q3ErdVhIZDNycWhqUFJwemVaT2hGYis0bjhWTjJkZTNRUkVSc21rM1hCVldR?=
 =?utf-8?B?aFh0VEdGRmhET09KcFo0U09ncmZsSTZobmdmQTdtTGxQQ0wwWkh4R3JsSTlx?=
 =?utf-8?B?R2JzSWMyVk1Sc1pBTWhkazF0SUhlVjZRNG5ESHZBS3htWFRiOVpQbjhVNlU1?=
 =?utf-8?B?bWFjSHdaRFJTcmRhMGJpNUhyVEFTOVJZbVhVb0xkRGdCZnFySXlmOUNXbXpx?=
 =?utf-8?B?ZmR4ODY0Y0NrdmpQeWpSeDkwOWRxbkZkUFJvOTVLZFJMSWJIMEk1RWw3VHd3?=
 =?utf-8?B?VmVMajdSYzEvWGFvaVNWeWpBZGphd2ZvdkdCWkM3amlLdWpTdzFsOUN3eVV0?=
 =?utf-8?B?dEdKUEd0TDg1dlNOYXBXRThLUW5vc2N4MXl2QjJZVDRkUnF5OE9SQmd5S1Qz?=
 =?utf-8?B?eUd1VkFDbitnckNkRm9naEZFQmRYbUpnSGpqcmNWOHoyaWlQTzl5WFFpZ0Yr?=
 =?utf-8?B?N3pkbGFUZitxTU1zRFN6UDBHV1VzbDdLSS9EZWJDcFMyNlRKMlF0blJtdmRk?=
 =?utf-8?B?R3ZJeXVWMFBicXh6M2puY1pqRTB3TnNhWVRNUVVYR2UzZGxSNmhMbCtNQlgy?=
 =?utf-8?B?YW90VWdLcTVneDd2cEYzMVpjaHVuUDltajRPbHp0SjI1SS9kMmhBZGZ2cnNo?=
 =?utf-8?B?MXd3Tm5XdDAxTVJRT0dqc2w2TFpUZXNmeDR4bFp0UDkycU9ScnlCY2F1WnBN?=
 =?utf-8?B?TFdIeFlveUNHbWovNnpzOWZzTGdVWjRtZDQ1ZVhPUGY4ZVFXc3VmZ3JDekJT?=
 =?utf-8?B?Unc0RSt3WGpOSlpqT1U3cW5ESVpYWTNZNTZaYVE4aHNxaVJxdnNKblIvNkpn?=
 =?utf-8?B?ZG1mZkxuZFFOVTV4MVVpWk9JaVE4NmxPYWZMR2JPOEFnQjRUdGdyUT09?=
X-Exchange-RoutingPolicyChecked:
	Uy6+06g8m09D5tvVmAQRM6ccAg5FGE+dvBDs6aWQTu4BnMzNRq7FWqpR5Uslvbaa0AeRb65E1tOdKdKQc9vIDGJ6efQJDeo66mh+cpGvWA+vM9mEdpxoRnKnhDCG2vhqJlbVEiN5xT2+brjglCDtj+OftX7//LsviHG2bixQ0wiHY74UF5iEHa38/YkRi4Ke2ndFXaCXPPxu4TLlSsdROKmnI+Ov1H4+Uc520H84wC9cpPZNV3ofzLs5lZkrg4X9Ctgd5m/ehWia0AHjYhpEiB+1vm1dlXCl71zu7aAvBEb3jf6zlK30AWOfsCEmmNnvZnBl7puk8l6YbBEBlKDDVA==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3491bc82-bd1a-4585-928c-08df5b6c729c
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 12:02:24.8036
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wrvpVlQp3M2YerxY5vCu0J2sDaHAcRkcqXFRp9mH96QqUGwGjk5mpTb0VVjyAXN3kMN1Gt3/zPDijv/xYfz7yvjlL5qM6fXiN4jc+YV4KwU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR03MB6468
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX50+0jGZRNKRe
 UI6R7wMsqH1swYzUoz27xa+9hulYpxQhCoK+B//UmCLRX4s/fs3mvuxax1F98KgV8pc7IbuqHzw
 1PVypNaZONSRpMHPwGyaIIcuk6EazEW2JDyMHpDX3MdnDeD2vXeD
X-Proofpoint-GUID: s4V7V8t1cUg70_87V7Fu0xTwIrxNHJkO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NyBTYWx0ZWRfX3cEvkQwVZFVd
 2k/lB5MkWaLQ4CED96+v+gm+rRlRuRLlTQW5qyndXlC59K4cZDah1wWqEcZVmoKWuWCpq7lE255
 5zt1C4bibe7SEQ3rySb7yeZpCdkArUEfEdvSo1fg5cL3+e8XfBzwiwKVY1nnxwfOGq/Pi99anor
 1tTQ5OPWKiYtyOFONcOhOSEr42nYLUkBrCVxSEV8GUJf3NcWpv4CRncfKswNvdyg7CPKyccDHcX
 roFcHkeSdAOovaDmDiP9DFFXdv/cQ5Fxb7dv2L1QwzWSI0Z45nXzew7AFxS80W4N7cam5HPMThS
 QyCBGzXIsFNJvwQTuV2pzQ4iro4/m3nhQeCbTxJiahoNh90Ktrxmh4drKEfR2sTV6EPmo01iTAS
 3b1BO7FjgU3OwSEJ1uuQ1kRGzMKNvgNsDnHGptMVhZQP2jzPAJFhJKY9l7OHwFCKRVy8oXLSvpo
 6CMgjPaulZbKhweFRvA==
X-Authority-Analysis: v=2.4 cv=CbOdd7rl c=1 sm=1 tr=0 ts=6b227dd5 cx=c_pps
 a=f2oOq7llzQIcdXl5NAnHtg==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=_jAD5XSDOtq9-5Nde2OG:22
 a=yC-0_ovQAAAA:8 a=gAnH3GRIAAAA:8 a=VP9yee2nhwYCoce3tMYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10 a=zZCYzV9kfG8A:10
X-Proofpoint-ORIG-GUID: s4V7V8t1cUg70_87V7Fu0xTwIrxNHJkO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 malwarescore=0
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160047

On Wed, Dec 16, 2026 at 04:23:03AM +0000, Kuninori Morimoto wrote:
> struct snd_soc_card will be capsuled soon, its member will not be
> able to access from non soc-card.c.
> 
> Don't use card->xxx_list_head
> 
> Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

Reviewed-by: Alvin Šipraga <alvin.sipraga@analog.com>

> ---
>  include/sound/soc-card.h | 10 +++++++---
>  1 file changed, 7 insertions(+), 3 deletions(-)
