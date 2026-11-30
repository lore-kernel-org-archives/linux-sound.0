Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079559;
	b=cL4cAivAGmUp3IRrpVKFR6KdUnv+8QXRodXtzOiaHhppO94UuME4wO8Ssdtq5bhVLmyY
	 mGGO5b60YV/2M663knRvFzlLFulhVa/hnN+lHWDTSabALBzYn+oOVqKPhWZQ0c6VXHrig
	 v/E1rHo3JVnOwJmreCVu0KFEFZpOkaFh6Kijg1FNLdNnGErxwkWqy9DNsAjPdbIQfZ6g7
	 fmJCM3vOQxsF+opKzGPJe13cgytT/q9o97BWL8v/NHwvtYfamGSU31Jet9PCJCIPnpP7g
	 hpaDSDzxCckP00X1NWnsw7a2/rPgX7qyczxiz50+qmLFAeufUhUR89DEUIFGVGlwjxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079559;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sha7AL4SGgHGPpqW4aFz7JYdbUvUvcX5LaDOE2gbQtw=;
	b=l6JCPqx2FxbRe/eJL067zZeVdKwt5moypDD7s3D82n91zwSJtVzd4Ap83U2fIUzce2Vu
	 idFt5b1vmcz4oHtSGrHGDXOrLjXHCZgU94xKwS5VFnAymbjJS2B8E5YW4jjF2iQ3jVckx
	 xDTMrTyglmSUnQSyLnbH2UG1nurDmGIdNq0wyPkQK0YBXSNEGY2yA3T2NbvFkt62jGU+G
	 19pxWmAUZZlQdo93TNJyB0i5LYZ8YHH6fsWkiQK+RfrUs4fiXX7zFfsW90cHiR9h1214u
	 GiOPI+3CrHkh3oE+7IlcpeS9CiLBnHhZWI70dxvNIP50mI3a2+kkZP9v+mp6hQyJG/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=analog.com;
	spf=pass smtp.mailfrom=analog.com;
	dkim=pass header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=atUIlnpI;
	dkim=pass header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b="d/xrUa2+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.135.77
Received: from mx0a-00128a01.pphosted.com (mx0a-00128a01.pphosted.com [148.163.135.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9994606A32E
	for <linux-sound@vger.kernel.org>; Mon, 30 Nov 2026 22:59:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9994606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=analog.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=analog.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vtelectron.com header.i=@vtelectron.com header.a=rsa-sha256 header.s=DKIM header.b=atUIlnpI;
	dkim=pass (2048-bit key, unprotected) header.d=analog.com header.i=@analog.com header.a=rsa-sha256 header.s=DKIM header.b=d/xrUa2+
Received: from pps.filterd (m0167089.ppops.net [127.0.0.1])
	by mx0a-00128a01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUMCtZb2218808;
	Mon, 30 Nov 2026 17:59:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vtelectron.com;
	 h=cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=DKIM; bh=sha7AL4SGgHGPpqW4aFz7JYdbUvUv
	cX5LaDOE2gbQtw=; b=atUIlnpICdy1QyN2c5vARZwpZ6IRdaydv4O/RGuZQR2YG
	dtR+czc8h8cFKdszN4LfkltKB/5NQgnyffPTFcGghs5IReD95Kmi8dsKk+wglxmn
	5Fzmcu4y7+YT+dT3e4x5pLXInydU45gLGXX+TvOFdiyyMYuee2uOiyRdJadDVGOu
	Yx3pkXLs8yr2WiGV5st1BxafkytTRwcRSjLSF4JqtR39vj08z0u5SyDcidw3gXYv
	LM67efkmddcX0cLc59W3/X0UCRsdIGCp+TZsvtqXRgfRsCC7Kt3+mWyraDyu2fEF
	QLeKr4O7SxHIQaPP/DWeE2V/+5UvxUo/pqQ33EazA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=analog.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=DKIM; bh=sha7AL4SGgHGPpqW4aFz7JYdbUvUv
	cX5LaDOE2gbQtw=; b=d/xrUa2+EmjdBAPgvyRFbcdBv2jnVE55mOSMNXLFYfxNM
	zrgsMXyH2B924XRt2qHBmM5Yul+T8CKELdbVuaJIamhcntTi7RQUtQAAjFka3clp
	QF8Z/+ENUCcWcz7fRO7s5Bl9xNm3FSJ8LRXi6UjNiKZoz8p1vVULjbr09OuqK5lZ
	p6oZDs2fMX+dPrcqOw1UdXyLctKEEzsNjfmNme08z8cTaz3PNQu4tc5OfVH0dcTp
	3EQSM3L/iPqBRibCnI+XSB1QoSlg6pG/VA6H5ucG0Rft70czYOoK1jh2QdQetyZS
	6vrOc++Sb1Vxv641jwO/CeBYR/RuYm74F56wQUgyw==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013070.outbound.protection.outlook.com [40.93.201.70])
	by mx0a-00128a01.pphosted.com (PPS) with ESMTPS id 4j7vr73wfe-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 17:59:03 -0500 (EST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uH3Bt1T7KyPcFCTZAJDU4u2vcDsgS62Nz7EiaTMK7xl+XZDlAHET0RQbp0RBMCxSxZ/a+saVh58HgvYbEpRZjZlrWaC53NKbNPj+8a7okSqtoUyTgCul9ezY5EVVZY3zpUFrBJfz2os/kRgfpZ1IrSVEIKaGHuhqLc5Xo1Rg8Ri53ULBXJvWZt0oaeGuKBNe23yG1IOIb3sIYiurxAv2rtNfYbvjm8+G5QiB3gzLvxVxH1FUf8sRBPBugakk5VSQuvatTkPqZN2DIOFZHaptB0BY5JsfWas6he21/B+Pep2bZdQDqUjnmzlmWSDmgeSoQloM7pK4ONQaUW98wnpgEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sha7AL4SGgHGPpqW4aFz7JYdbUvUvcX5LaDOE2gbQtw=;
 b=GmO8Q5rPWIQdmNE2Mnqo0e+err5ux34RnhJNdsk8FmB/jyoXxxXCcMIGiNoDIqgP0J0ppKFB2WKjtayB5O2tgEKjp/ymI2SZd6QFS7tL21FJJ3bXQ2O7yjJFd/Vsu8aeW+WTZe9UWpiqgy9oDgXxQGgmn/VR6bWi9VJ1ab6LU8pcwpQwBw8ly66pYhsnUBp5h0fp0AszQXrhPXMaW5NZzmX5oGN+C6MW4/k+0hqWCMUDOpfn6KniQ7mbOft4642gyBZOayC71dY3S1QUVp3/XUbS3j+2fwQ6KVzinQ06RfQzKkdSXEmDUw4OiRME6AU+hw/B3Gl8MYbBanonIJOQYA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=analog.com; dmarc=pass action=none header.from=analog.com;
 dkim=pass header.d=analog.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=analog.com;
Received: from BN9PR03MB5977.namprd03.prod.outlook.com (2603:10b6:408:132::11)
 by CH1PR03MB8143.namprd03.prod.outlook.com (2603:10b6:610:2b1::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 22:58:50 +0000
Received: from BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3]) by BN9PR03MB5977.namprd03.prod.outlook.com
 ([fe80::9687:b756:5de3:28f3%6]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 22:58:49 +0000
Date: Mon, 30 Nov 2026 23:58:46 +0100
From: Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, linux-sound@vger.kernel.org
Subject: Re: [PATCH 06/11] ASoC: soc-core: rename list to unbind_list
Message-ID: <aw3-3ELTTWV629tV@analog.com>
References: <87v75jqh7j.wl-kuninori.morimoto.gx@renesas.com>
 <87mrqvqh5v.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <87mrqvqh5v.wl-kuninori.morimoto.gx@renesas.com>
X-ClientProxiedBy: FR2P281CA0044.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:92::18) To BN9PR03MB5977.namprd03.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BN9PR03MB5977:EE_|CH1PR03MB8143:EE_
X-MS-Office365-Filtering-Correlation-Id: b66477bd-ad4d-4ece-cb28-08df4f357f2c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|11063799006|261021121427099003|261021123027099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	VeMPGDegnMabdW/Hm7fMGdjDoQmX4XMZM+6HIAPnd889LM+WcAeiWsPVVOsYl2bBYITa7BYqI3+VLtmNudWDF/g3wN7S5bU326/MLlBXG7+yddNf+oDyvhR7TU9ARls8vE6DA2SbltbuFxn/6RX5WDH4x1oGmw6TFdozw1bno3Qt5d8FiRbBn6OqSjqGIn+Jrxi+GUoIV+i9XFUHbk7ZgAiY61DCCl0gwYlKOn5PIs+TIkBiseIWpFZSVJ+xtS1xIHuEfaOtfBzfo8k60hy6xPMNaj3jy4t0A/fkNQ68PeFbDPgGmeQOQcXEcdryLDOgIBg9Id0bv22s2h8L76lv8ycJOZpBq7UoahZuida9NwsLJV8tdduPJ0ohP6MMZjnQ59Q1YCqEkeX/BIupcsI/y0Z1Zn3KthFlH3W6hJ7hC572SC0vcyN24zRo6iyaSiUNiMSpNW6ya3oqVYfh9vVjS4MlqjUPOAsIx3kQv999lfTXqn5WhuwOvcsUQ737TSUpES4OVYHHttfvWdGygHCkOAozz1CGvY45a7g7ERzd6uWbzlAiL7PUthzhxAcxM+PH2yYLlk4Q8ffGxqNPzzPudMrx1N7VUWSVmc0qoZHB0Qs=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN9PR03MB5977.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?R3hJcm1DOTcrd1ZhaXJnVG9zRDcybHlYb2dOdmxjckY1NmtIbmZ4czIyQ3Vw?=
 =?utf-8?B?cE5FRTlSVHhsN0pKbC9YeHZ0SC9TMkYzQXZ2ZFZXeUc4V2JFWkxEZlAybzRG?=
 =?utf-8?B?UEVzT3hxRkJxVUo5QnJ3SlhIWDRsMWlwN0Y3UEg5MEZVd2NtSTB3RWRRWHFN?=
 =?utf-8?B?ZWM0WWxqTEtXR3orNlovM0RoQjFHU0Q1RDdDajY3eTZMdFN5Z3IwT0x6TCtH?=
 =?utf-8?B?QkNlUUlGdm1sSUV3Y25malowLzZrc2YxSjBDSE5TdkFqbVFBaDJwNmR0dnFI?=
 =?utf-8?B?bU15RzhpOHo5MmtRbmFRZ2VkWC9CdEprN2p3N2NQa1FGYUtxc3JSZUFsLzF4?=
 =?utf-8?B?UWlDUHNnZ2lMdUpEMzlSbDYybW1VUTVLMkpJY21lNklCalJmYVVSc2hvVUVG?=
 =?utf-8?B?S2lZa1pwdVA4dkREc2xBN3NNR0k3TklyalZmRGM2VGJYc0huUXlXQUttcUhU?=
 =?utf-8?B?MzA4c1Qrbno4d3k2QkU3QzVyL0EzdEp0czNFaHFVYzFiRHNMMVhRcHdqajdF?=
 =?utf-8?B?WStuV0RWS1U3UFFWZjd1MldaLzBOVnV3cmxidDd6QzFPaGZQN05JRzJpRWtK?=
 =?utf-8?B?aUVkRVNUVmFtTlJtSm51NGdhSzB0MVZDRHhMUUtnVWJ5bHRJY01CYUNycFVC?=
 =?utf-8?B?b1kzU2c0TTZ3aERXbnJXWnh0c3pUSERWNjdGQkxNWFo5VnhLS2ZjTTMzWXlU?=
 =?utf-8?B?RnhMRVg5ejQ0M2hPQWo1WGp1L2pRdnFSaVV6ckZES3d0VmFSdkFUYUhsZVNk?=
 =?utf-8?B?Y2JhVWNvbzJzcVlBZzFubkY3TGpWeXpkZ0lzd0tCTlBKVlJleGVTUkFHSTVs?=
 =?utf-8?B?WldkNGcvV21JeDBQS2k4NWo3aFpWODEwallUVk8yUFVkNUJRL3RVZFBpdGRZ?=
 =?utf-8?B?THl0Rms3b2NLME1abGxOZ2tIZDB5bko0VUl4dEdSOGJUTUhFdkxYbWhrVzVX?=
 =?utf-8?B?WkwyVDVTSStxc0dILzhISG92L01sZ2ZHRmt5SE1YVExNWnRidExocENRVE1S?=
 =?utf-8?B?cVAzNXQ4YWhjMkFkbXpkSTVMcGR2R1UxKzNRZjZjWXdydU5hUWx3OVM2TVAx?=
 =?utf-8?B?cXVWcEdXdkFPQjlORjZKMzE3UHNIWFRabFlRSFRXanZtbHpuVU1va1lydUJr?=
 =?utf-8?B?cHY2d1V2YXB1SCtvTFhFUWRyU0cwRFdQVnBCT3JwZ3A3eTZ4aEU0UVg5bGtE?=
 =?utf-8?B?eXFmSVN2TUU3SVRFTjhzVHl5aDlIMlQrcWlvU0RHOFBvcU0vUmltTE9oVVNR?=
 =?utf-8?B?bVg4bTUzbG1rVUl1Y1dpeXIxRFI5TEZ0cGcxbnh4OEtPMVh3OUxHbXAvd3lF?=
 =?utf-8?B?cEttYmtNNjZCT01HMUY0RVNIUHErbWtOTDU5K1JQSU5ORDBvbkxITXlVaDN5?=
 =?utf-8?B?dUxrVDlTaDl6NjdHNlBaYlNpenczbVNGQmpBakIzM2dCSkpUVmJZWDZ3V2Fj?=
 =?utf-8?B?Nkx0TFo1a0R4ZmZacG1VdGU5RGR3NmZtM0piNG14ckhpOXlEbjg4QW9YTDY3?=
 =?utf-8?B?WDRGNW9mM2tmV1lhUzlybE4xekxDNTNjcGtNSVlrZ2xWRWFmQWdUb0xOcE5L?=
 =?utf-8?B?d244aVNsbitReklDRGsxUUt2TTNKWkxwV0dtOHhiRUxYWnZFZEl6ZTFmWjkr?=
 =?utf-8?B?dHArNHVHalBKV0hiemJuQnRlS0NlUHVGaDd0NTc4L1ZCejVDc1dIYmVSVnl4?=
 =?utf-8?B?RDllTzFwYmxGR3IvdTRGeUwrdEJBQ29YbmZxamVjcHFPZTJCZ3V0MVE0bERz?=
 =?utf-8?B?V1FsWDMvRXF4dnJ5NExTSGl0SXlsQ0picVVzVDB5bFlGOEV1UWdRSTRTaWdQ?=
 =?utf-8?B?ZHE2YUU5OGVhKzA4dzFqU3FBK1Zidm9mdEVCQ0k2ckFJRmpwblZkbXk1ZENj?=
 =?utf-8?B?RkNXVG9za0k1blc5MGhPc29DQ2VxUEMzQnU5Znk0MEZqYVV1VEVuRWsyZ2pB?=
 =?utf-8?B?K3hPRFVhOG9Ya3ZPZUZiTmRFSTU0YjhzSm9sSWRpMkMzcWo0bUFURG1BN1Zs?=
 =?utf-8?B?TU9wdGxkcGNvYXZQanhkU2RZRWtwVkwwQWE1V3RmY2xPdDI0bW9DTkdycUpD?=
 =?utf-8?B?d01xMVMwbUFqdDlMYXB2WVJGYTBtbmY2WlhNUGwxUlh2TWJXSHBKeUNzVXcx?=
 =?utf-8?B?TUNvVFBSeDlMSWc5diswdmZMcjVWN3k2b2ZEY1Y1MWNraElUSndMS09XT3ll?=
 =?utf-8?B?aXNtb1p6N2lmUUJRdmpUWUV0MnM2alByQWVHOFBPY3dGb2duOWpqdGlzcERQ?=
 =?utf-8?B?Y2l0RUdSdUJ0a1BrVFR3QlRicDBrV3NsZGdaa0VLQkpyZElpY3JjWEVYbDA5?=
 =?utf-8?B?aWJ4ajZ3SWl2d0psT3NLZGJsYi9qcm52RGNTRjNoRjVYWWN5MTZRdz09?=
X-Exchange-RoutingPolicyChecked:
	gwKwwDcHEMFHoOGiP9V8a2xi8trDXHqmPoY3O8qFDJsBzDxxeiIhHup3+fDY9v1ykBGp2TTrS5rIeBRA6vcl9BRMVDhbiArBz5bzBP1ze6/D8oz7sSXkHvl5ApOo1yU3lUy5NuYKunyv1zOTegmqviiDV+2/TCSNJb+dEHOrXjvNufL/XGbwkxbV7V8WTe/bGju3EON1Idyh1oMOWKtjeCB70dpuZ8tOlD1w16+nnYXb+W7HaIETn57PRy0QWqtzk/FSYKEYv5giFyLY4HV1TLyBzsDipQqA+VRlw/BREC6ttiVarnbZOgLgA1Q6k3Kfr7ucnbEqzHoxrw2EpxNioQ==
X-OriginatorOrg: analog.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b66477bd-ad4d-4ece-cb28-08df4f357f2c
X-MS-Exchange-CrossTenant-AuthSource: BN9PR03MB5977.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:58:49.7119
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: eaa689b4-8f87-40e0-9c6f-7228de4d754a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5AKgM0H/Mdf5zGPwhQuNYcNa9AntmBZkJKXHlg5OcJyWkm97idFazXFkXJyNrULCaLHB57Jr3Jg8bIWQKsiy42iH+qVqOkc5+P09m7a2qGk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR03MB8143
X-Proofpoint-GUID: 3Z4e6qm-QFwGdxvIusvmQTdRya-dErr5
X-Authority-Analysis: v=2.4 cv=GvbXaU1C c=1 sm=1 tr=0 ts=6b0dffb7 cx=c_pps
 a=IOfmNx34m1n4z7i1CuCPOA==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=0sLvza09kfJOxVLZPwjg:22 a=Z0pTeXoby7EwIRygza74:22
 a=VwQbUJbxAAAA:8 a=gAnH3GRIAAAA:8 a=yC-0_ovQAAAA:8 a=L3xTk2c7LF9DrOBw8jAA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA5MiBTYWx0ZWRfX3mbaejhP+v8u
 DITKkhA6OVPH0GonOzc+lsnJPlZ/otprOO53phiR2fHri/cjV1Qlwi42a6Ep54Q2m0yWfXTT9g9
 v8A6OKJ+hIhQdnpilexzDah0cu1iFxFxe1weI2n357fdN+groVtDV4uE8t6/9KkH9JETy1WcAgZ
 HvksNxk84KrEO9umxOIEfsRyArc+VSP0p/XAzHYOXyy42pOpp7qwANeaPTtaNfOEqzWkkixljDc
 YQY3et1Ckl6Q9kLhh2+79MpbLdn74Phk5yE6NN4MLspw/q0IPtxXv2Bf/XzsCJJ4lAZ+Ku/q96O
 uqa5oIrPE0UaK3XutTGuy1jtz8UlZb+QpgwscaQ8RKXHiPRmx3WWu8QnCASGHzb01Ayozyf8+db
 mIgwtg86PKVjwVWUsOSDQrBAa+mDOtTDY5CMYn7likAhx/iUPDhcv/pMQZgYcmjN2CJSPWumm/z
 6s8HY/pxqWigQ9LUW0Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA5MiBTYWx0ZWRfX/gRBJ1Z5z+R8
 5mknVWrCrn1If33pHJLNfiqxWqPYnb2e/7x1v/1JtQFB4zSWGlKFtj6NpKIFYG3ls6pVbGPAuxA
 kMtaaEKnSisfWxEGcMu4V+1UG8WWZb9ckx/jtCwC2mgqINZbUwo+
X-Proofpoint-ORIG-GUID: 3Z4e6qm-QFwGdxvIusvmQTdRya-dErr5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 clxscore=1015 bulkscore=0 adultscore=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300092

On Thu, Nov 26, 2026 at 11:58:20PM +0000, Kuninori Morimoto wrote:
> Current Card is using "list" to connecting to "unbind_card_list".
> 
> It is unclear and confusable naming. Let's rename it as
> "unbind_list" and "unbind_list_head".
> 
> Signed-off-by: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
> ---
>  include/sound/soc.h  |  3 +--
>  sound/soc/soc-card.c | 12 ++++++------
>  sound/soc/soc-core.c |  2 +-
>  3 files changed, 8 insertions(+), 9 deletions(-)
> 
> diff --git a/include/sound/soc.h b/include/sound/soc.h
> index 290be882ecab7..e8e256b7a0fa6 100644
> --- a/include/sound/soc.h
> +++ b/include/sound/soc.h
> @@ -1039,8 +1039,7 @@ struct snd_soc_card {
>  
>  	/* lists of probed devices belonging to this card */
>  	struct list_head component_list_head;
> -	struct list_head list;
> -
> +	struct list_head unbind_list;
>  	struct list_head widgets;
>  	struct list_head paths;
>  	struct list_head dapm_list;
> diff --git a/sound/soc/soc-card.c b/sound/soc/soc-card.c
> index e0f617077ee80..951ae9ff13557 100644
> --- a/sound/soc/soc-card.c
> +++ b/sound/soc/soc-card.c
> @@ -17,7 +17,7 @@
>  #include <sound/jack.h>
>  #include "soc-internal.h"
>  
> -static LIST_HEAD(unbind_card_list);
> +static LIST_HEAD(unbind_list_head);

As mentioned here

https://lore.kernel.org/all/auHFjRP6DFG46RTQ@analog.com/

I think it would make more sense to be called unbound_list_head or
similar. But it's not a big deal.
