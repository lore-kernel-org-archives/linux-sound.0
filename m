Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797385153;
	b=a9F+6u4dp0y6q3lCZRqbTBizhmSi2sbmEFeRRei8O5kEaez133FfCSC7uDk1sVYJGjKB
	 1Bmpj0YR+ZZobEYnJ/nGi72NfQ3VraFa797FHgt3e0DfucX0k7fA2IAGixAdjJDDxgmOT
	 ZWIUavWm1FdhiGFcy8WQ7BGbYJNV7xvyy6+bI9Xx0/rmJiHeCnC7pF1w06Rn5W4+P+2GN
	 FC5cHEzOGWSCSxLihEpY2lXT5CJPloWKiPwq838UTi69nRgdjaXl53/Uu8OrRPQK2U6nT
	 97WfBX+eSI9B7lgH7SA1rpfAHHI9Wz34VEUwV1K06x0fg98+ob0wld9ixY92ZS9DiNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385153;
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
	bh=HakOgR+Zf8mgnzHUKTADTU2CUhVbbuTcaI5wH2ecA7g=;
	b=rk3xu88H7xJyIz9NrcvENn+mRCJXHrtdFKOpcOyZLovvjw6wrlLNmwOSgJnUNbWHj4o4
	 1y7ddsWZ+NgsLrzLulFHzaqIdCV9KbY6goywzd4UCZQry0Rz9qyhqoO05P7b97yH2UchF
	 xpw56Sf5SlDtkO7mqd8Z5VZh7lupsrHyR484kbIvATeNb4wQaKwDF6lb4cDNsZjWVUthn
	 VinvVvBw1MK+D1rb1U1AEm0liz3CXqLzZepBlXRPthgY7p1vw3WQNMUnxq8BwgFkpTSER
	 l7jxvczVKXQE2XKjGJq/75W+rneCciCqA0reXsFRo97JuSyVRhoj5L7nledhnvIb2wA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GE7MPcKP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.58
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010058.outbound.protection.outlook.com [52.101.201.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 660A3606A31D;
	Wed, 16 Dec 2026 01:39:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 660A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GE7MPcKP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fkIVVhg88M/mDTMidb0fQE+v2o06iGtz9xhefHzB17tHKhqZTrEB5DnjigvUhAb8I5QD1ycIUUGtikvcBKFc3rghbnXnGx3d0CIdPWPbqdZSChINqcBSu6VOJhtLp3cX4pj0tytad+Krged8E2BDQIOy8xRG8gANh9T3NnVNMyDMB6ajn3MzxC77c8e26nqzM61sTotsUMT+dJLEVr41y/7O/sH22INSd0yqSzkc/mF6rBXFqY1SQbAWmRg5mL+ecUDYF6mqciV3azDzodfQ2/fRHZ5IobPd0SAqF/+K1Ech2hOZ2u21PWREOIsJOgFhsrjJN/CdtllvfPm9ILNYRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HakOgR+Zf8mgnzHUKTADTU2CUhVbbuTcaI5wH2ecA7g=;
 b=kasj2EweJKTaGYTKTquIrCWnNYBFQmYpcby9c1Mx4jEq5huCkyfz+X0RJ47P8ORdMdarn0561p/Ar2qC12TfvMbLQ06WN2ABAZnPx8CZlO8CNZy0xS3D1lVMAoe959SMhxSNAl+BxAYaO8kYEtfospyfdCLkpH6D36xmihw7PaD6tXjsn76w7Q3PCvudPWQ1j6TCbDWlMCfGmCn1gn1Qvh059dQJUbS+u6ll33fJw4QdC8OX2wg9LSEkguA+n65JFGd5MXxALkqf4RLBEKzCDrWWTUUxkrQEQW9QnzfL+ab2/M7MwhXAl8ILF9AV4CXgyNiHZ+nAqqHD7YHUUV+dGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HakOgR+Zf8mgnzHUKTADTU2CUhVbbuTcaI5wH2ecA7g=;
 b=GE7MPcKPzJGl2k8iaNA6ML44SlzkyZun7BfYzke7cjdE50uNQn9A/NvKd+jk6YMC8spBlXypt01Y22flOqtJleedsBWYZLR4TS2asyCYxOQgfnGZaFylYvIjf36aDcVcCEDa4lcnfljHL1BzWqjjUkk6wIeCq5vyUToRyU6r26E=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by FT1PR12MB924478.namprd12.prod.outlook.com (2603:10b6:170:21::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 01:39:08 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 01:39:08 +0000
Message-ID: <2db7e16e-6689-44e4-b83d-fc997718aacc@amd.com>
Date: Wed, 16 Dec 2026 07:07:35 +0530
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
 "Harsora, Deep" <deep.harsora@dell.com>
References: <20261124085033.682755-1-Vijendar.Mukunda@amd.com>
 <20261124085033.682755-11-Vijendar.Mukunda@amd.com>
 <SJ2PR11MB84246FF6551B8809E6FE43EFFF5F2@SJ2PR11MB8424.namprd11.prod.outlook.com>
 <e2a8ab8a-09b9-4898-baa9-aa54bc21bd54@amd.com>
 <SJ2PR11MB8424A20868046EEF245FC5DCFF5E2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <SJ2PR11MB8424A20868046EEF245FC5DCFF5E2@SJ2PR11MB8424.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0096.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:af::12) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|FT1PR12MB924478:EE_
X-MS-Office365-Filtering-Correlation-Id: 063dd95f-4523-4210-ed79-08df5b156085
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|10067099003|261026121527099003|261009223027099003|261102123227099003|261028144727099003|261021123027099003|261022075727099003|261026135527099003|261022113327099003|261021130227099003|261026140227099003|261021135927099003|261022115727099003|261022105027099003|261021121427099003|261026130827099003|261021133027099003|6133799003|4143699003|11063799006|56012099006|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	d7a+kkWuFsNvUEK8XZcnQFexOVGGhuvd/cLMrNE1yZdkmwkgBw7ioiYOS4/LARllm9PS/1j5NGhaLbFGreuZhFBXA9TstOxMSwVAYSd4s9syhlSWi9lvNjNQWkxvTr8DK+VnO6qK6VCnl2QSQ6zrVeqJ9usk2rPrqnyySJxnwl/xHxN/XXCanOzF3dCQF0tD/umYRi+9OcrcwuFL2CVL8+RTyF8k2eX7b9sKUCX8Iqzhn6SKT8egPwFS51qv02iq/YPhoqcBB8erWmn8m4Iimao3U+uwpbIxd2Zr+qilBBFfa9FZUfOxXFaMqNA7qU8KwuBumUYVEc3vP4gRnNUHlYMgh5gZ/0ryFW+qbfRS+6ZTx0WmLL9NHU2IZfJO/QrkYAvQBOBQ5Nqf5KOG9ahS9dWcSxREZtUA1gCrAoTpogrCkpSIw8WfyrTprvBug2jr/A+9WjhT+sqxD431KDCTA4/bArGkNaHo0IA4+DEu20bVbwsKhRD7XNuekDwcJ6wI/GiVRSxuFwIi8x4I5JQ3ki9jPG59NEyFspOiKRSMLKyx9JWgFGLS5Z0gPX2c6Y4ImfZWUdqJyXlzqsELeLVRv1Xd21KAEsNhCeEi5rGQ16WZCV+RsZTyu9EJaQzmB+c/G1qKlRmJzTXLwyFFT33QrbSRFOi1/ZgW1nrx1Ea90z4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261026121527099003)(261009223027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261022075727099003)(261026135527099003)(261022113327099003)(261021130227099003)(261026140227099003)(261021135927099003)(261022115727099003)(261022105027099003)(261021121427099003)(261026130827099003)(261021133027099003)(6133799003)(4143699003)(11063799006)(56012099006)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WUpCNUY1d2trWmdhTkM3RU1Qd2diU0w1ODVZdWFYTEt3L0g0eC8rN29JZEVS?=
 =?utf-8?B?ZkdvNUxnaXhjS3hsL1RnRnRsTjV3eG5TUWswREt6dGZ4TUpMNjRSMFM5MU1M?=
 =?utf-8?B?SE5xdGNwS1MwY0wwOWJ4RHVWWTFuamNHUjJ2dTlYVGVBd0V1OVJRL25ySVhM?=
 =?utf-8?B?bVVXRmQrU1A3blZIeitWajByeDRCeGdYZWM4QTFTZHMrUXRhMWNYYjN4WjFP?=
 =?utf-8?B?S056NTkxZUczZThwK0ExRHdjMUlRVFFDOWtPbzNLZDNTOEZKMnYwVGFYamx6?=
 =?utf-8?B?aldMdlNwbmh0Z1NIU0QzdTNUZkMvNWpkMWlaSVlvQ2s3WGxvWlNtWk9wVVo0?=
 =?utf-8?B?QnhEOUxkOE0wdTkyQTc1OFBIM0h4WHJVTTJCNzRadWF5L2JQUGxKUjZ0OHdh?=
 =?utf-8?B?THRkQXBRSXNXeEJEWENrakpSMEtGQXAvNEFhT3JSdFBCUGNNYmcrRkNpeEtV?=
 =?utf-8?B?eXQzQnVibHBKYkFyREd2ZUwybExsZXQ4dEVZZkQzRXo0Y1pQZ1lqMEdROXQ5?=
 =?utf-8?B?UXc3NnUwR3dKRnA5d2czSWpRQ05BNkw1VWpNdVUrU3RJYkMrWFptVkJYWUE2?=
 =?utf-8?B?SDNDa1lNOXBaUWZFNFY1RTZwcm1xNFBOemVpcFhURExzMUhtUm9KdHY4UGpl?=
 =?utf-8?B?TXA2QXpndmRnTHJVdEpHbGZMeklyL2kxTTRuWU53dFBaK1QyTlg4b1hzd2Vr?=
 =?utf-8?B?R05FN2x3T3ZXYmgzNXBLL05XWGZ0cEd3KzBKdTk5NHY4Tms5UUZsNmppcVVT?=
 =?utf-8?B?a1YzUS8zV0EyR0FIRGljU2tHR3JBY0lpbXcxOFJsUnBrZExYM1lqY0U3QVZw?=
 =?utf-8?B?ZFJDaHk1LzBFZXQrcnFJcmcxamNyWUNaTHh4VTlmRTRGZlJWa3NVeXUwa2ps?=
 =?utf-8?B?cmdLZDE0bG5qU1M4RDEreHdqNlI0NWdRWWZodWVPNTR5YWhGR2FOZWhpcGdL?=
 =?utf-8?B?YnNEbUZ4aU0yVEJER3lDYXBFVUp3YW9TZ2Zyb3lEU04yWVZJbGNvUGxXdVhD?=
 =?utf-8?B?bWVNNHpXemZjQ05VNFM3ZldpSEtOa256Y1FwMjZhdWN4L2lCaVZFbEwxMXY4?=
 =?utf-8?B?OGd5Z2c1WmtJeHhWUk1ZcHVGQlZXS0piVnI0Q1g0WTdQaDBLcGZzaWR6bzdh?=
 =?utf-8?B?dFBZdG9sUWpON0N3MmJqb0Q0cWR5d2tPbExFODlrUGExYytJZXVrenVMMFA2?=
 =?utf-8?B?RkUrTHRKczhBRU5SRTJhc2JWNExuUkNEMTBqUGduR1EwNXNCV24wMVhiMkha?=
 =?utf-8?B?TktPcFErL2ZjaFk0MWE3bktxKzEyVkZ0Um5XQVRzMVByRmFsSmtYOE81Qzlq?=
 =?utf-8?B?TXVBVlU4cDhjUnRVTUZiVTVPNTkwUFl1aHBGb0RYbVVwTnc1VDI4cDI2THRp?=
 =?utf-8?B?bTBPZGlCYzhsUW91MGJDdmtnYVNrY1MvNjlvM0VJZ3FHZDYvSDQwY2Zra1M0?=
 =?utf-8?B?d0pJa1JPMmMwQ3FIZ2RNUXFUTkhpR0IzMlRLWk41VFFJMEwyVW1kdURxbG5F?=
 =?utf-8?B?dTdPZm5FZ0QxZEZIQkdueXZKb2dURWk2S1U4b09vcFpWTDUzVmxPeG5zL2Za?=
 =?utf-8?B?Ny8rb2w5d01mKzNhNy85Yzl1d0dOVFBqcWhiSWNSUVhFUno5MkFSMkZ5QVRZ?=
 =?utf-8?B?Sm4vc1REOXBEd1poTGtLMFNMdUJTWERKMmxmUnhKUDJxU25IMit5V2JaOGI0?=
 =?utf-8?B?Y2taSVV2Y1RLK3JRb2IrUy84TGVFQys1OFVOYW9heXplZFBpNThDL0loSXlX?=
 =?utf-8?B?UWNGT05lb0Znd2JQN1NxT2NjVzFUdzdqT2ZsQm9vUGQ0bG9DZGpaSFIvZEoy?=
 =?utf-8?B?ZkJKbldVUVpldHg0YUY5cmlHODFiWjg4WGFNNVJ4eWk4N2o5ekFuMmtGakp4?=
 =?utf-8?B?Q09BT291NFhQWEpadGVtUlFScm9vY3FoeGtYcWpJeGVCcFJKTHN3ZFNqaVM4?=
 =?utf-8?B?ZVZ3ME9ROHZlcHpueFFJRmtPak5ISlFRVnhzY3RDKzYwTjRtMDJ2K2tNRG54?=
 =?utf-8?B?WWRuWVBuMUhPNEFLZXduTi9ITFNUU2FlQnU2RllRSUp3NWpFTTl5OTdrTFE5?=
 =?utf-8?B?M2M3ZkpnWHJabHBsdjNvVlhKU2c3NGZERnFDMkx4aUJDRnRSSm9BREU4bXh0?=
 =?utf-8?B?eldqZ0h4TFBseDQ4L2NZNVpBT0VHNW9QVEJuVkFRSzZramlpaFZKWjFSVTJa?=
 =?utf-8?B?V1hSRDVMdkNoK2liSURBbUM0dmJEYzVBSVlqQ01OOWFkbEJmUEp3OEdDcUlv?=
 =?utf-8?B?SlcrSERseVBHdUpqMmRCL2JYNnFkMmNEZGIrRlUwZnM3ZGFwTi94d290eUlC?=
 =?utf-8?B?TFRiVkswTkQ1QzB1Vy9lTkgxZi80cEk0TE5BQWNoeDFYcG4zcFJpUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 063dd95f-4523-4210-ed79-08df5b156085
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 01:39:08.4720
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Z/dRW9I+pYdPZUEmwrQoUwqF6GJZoI3lmjb19UldLp7EoKMngncHJ9QANJ2C/h+719GGmbwUDP8azWVKQW2FAA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR12MB924478



On 12/16/26 06:16, Liao, Bard wrote:
> [Some people who received this message don't often get email from bard.liao@intel.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
>> -----Original Message-----
>> From: Mukunda,Vijendar <vijendar.mukunda@amd.com>
>> Sent: Tuesday, December 15, 2026 10:40 PM
>> To: Liao, Bard <bard.liao@intel.com>; vkoul@kernel.org
>> Cc: yung-chuan.liao@linux.intel.com; pierre-louis.bossart@linux.dev;
>> Basavaraj.Hiregoudar@amd.com; Sunil-kumar.Dommati@amd.com;
>> venkataprasad.potturu@amd.com; Syed.SabaKareem@amd.com;
>> Mario.Limonciello@amd.com; Richard.Gong@amd.com; Poojitha.N@amd.com;
>> lee@kernel.org; linux-sound@vger.kernel.org; linux-kernel@vger.kernel.org;
>> Harsora, Deep <deep.harsora@dell.com>
>> Subject: Re: [PATCH v9 10/24] soundwire: amd: cache ping slave status to avoid
>> spurious disconnect on timeout
>>
>>
>>
>> On 12/15/26 18:21, Liao, Bard wrote:
>>> [Some people who received this message don't often get email from
>> bard.liao@intel.com. Learn why this is important at
>> https://aka.ms/LearnAboutSenderIdentification ]
>>>> -----Original Message-----
>>>> From: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>>>> Sent: Tuesday, November 24, 2026 4:48 PM
>>>> To: vkoul@kernel.org
>>>> Cc: yung-chuan.liao@linux.intel.com; pierre-louis.bossart@linux.dev;
>>>> Basavaraj.Hiregoudar@amd.com; Sunil-kumar.Dommati@amd.com;
>>>> venkataprasad.potturu@amd.com; Syed.SabaKareem@amd.com;
>>>> Mario.Limonciello@amd.com; Richard.Gong@amd.com;
>> Poojitha.N@amd.com;
>>>> lee@kernel.org; linux-sound@vger.kernel.org; linux-kernel@vger.kernel.org;
>>>> Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>>>> Subject: [PATCH v9 10/24] soundwire: amd: cache ping slave status to avoid
>>>> spurious disconnect on timeout
>>>>
>>>> amd_sdw_read_ping_status() returned 0 on a PING command timeout.
>>>> This was indistinguishable from a valid "no peripherals attached"
>>>> response, causing sdw_show_ping_status() to log a spurious disconnect
>>>> warning even when devices were actually present.
>>>>
>>>> Add ping_slave_stat to struct amd_sdw_manager to cache the slave_stat
>>>> from the last successful ping response. On timeout, the cached value is
>>>> returned instead of 0, so sdw_show_ping_status() sees the last known
>>>> good state. The timeout itself is still reported via
>>>> dev_err() - the cache does not suppress the error.
>>> The only user of .read_ping_status is sdw_show_ping_status(). Codec
>>> drivers call it when they time out waiting for the Peripheral
>>> initialization, to report what is actually seen on the bus at that
>>> point. Returning the last known good value on a PING timeout makes it
>>> print a valid looking status that is not current, which hides the
>>> problem this helper is meant to expose.
>>>
>>> If the manager cannot even get a PING response, I don't think "no
>>> peripherals attached" is a spurious warning, it is a reasonable
>>> summary of the situation. I'd prefer to keep returning 0 on timeout.
>>> In any case, this changes a debug message only and doesn't fix a
>>> functional bug, so I don't think it needs a Fixes tag.
>> The specific scenario this patch addresses is AMD_SDW_CLK_STOP_MODE.
>> In this mode the SoundWire clock is stopped but peripherals remain
>> attached and retain their register state.  PING commands time out
>> because the bus clock is off, not because peripherals are absent.
>> The cached value from before the clock stop accurately represents the
>> current topology — the peripherals have not left the bus.  In this
>> context "no peripherals attached" is a spurious warning, not a
>> reasonable summary of the situation.
> Thanks for the explanation. That makes sense. If you send a new
> version, it would be nice to add this CLK_STOP_MODE scenario to the
> commit message, since the current description doesn't explain why the
> PING times out while the Peripherals are still attached. It's fine
> with me either way.
we will update the commit message and respin the patch series.
>
>> The concern about returning stale data is addressed for POWER_OFF_MODE.
>> In that path the bus is fully torn down and peripherals lose all state;
>> the patch explicitly resets ping_slave_stat to U32_MAX before any
>> failable resume step, so a timeout there correctly returns 0.  The
>> cache is preserved only across CLK_STOP_MODE where the topology is
>> unchanged.
>>
>> The timeout is not suppressed; dev_err() still fires for the PING
>> failure.  The reader sees both messages — the timeout and the last
>> known peripheral state — which together give a clearer picture than
>> "PING timed out" followed by "no peripherals attached" when peripherals
>> have never left the bus.
>>
>> Acknowledged on the Fixes tag — will drop it in the next revision.
>>>> ping_slave_stat is initialised to U32_MAX in probe and reset to
>>>> U32_MAX under msg_lock before any failable step in the POWER_OFF_MODE
>>>> resume path, so a partially-failed resume cannot leave stale
>>>> pre-suspend data behind for a subsequent ping timeout to report.
>>>>
>>>> Fixes: d8f48fbdfd9a ("soundwire: amd: Add support for AMD Manager driver")
>>>> Signed-off-by: Vijendar Mukunda <Vijendar.Mukunda@amd.com>
>>>> ---
>>>>    drivers/soundwire/amd_manager.c   | 18 +++++++++++++++++-
>>>>    include/linux/soundwire/sdw_amd.h |  4 ++++
>>>>    2 files changed, 21 insertions(+), 1 deletion(-)
>>>>
>>>> diff --git a/drivers/soundwire/amd_manager.c
>>>> b/drivers/soundwire/amd_manager.c
>>>> index 18ddd489ad13..7b1aa2a87a32 100644
>>>> --- a/drivers/soundwire/amd_manager.c
>>>> +++ b/drivers/soundwire/amd_manager.c
>>>> @@ -549,6 +549,9 @@ static void
>>>> amd_sdw_read_and_process_ping_status(struct amd_sdw_manager
>> *amd_man
>>>>                 mutex_unlock(&amd_manager->bus.msg_lock);
>>>>                 return;
>>>>         }
>>>> +     amd_manager->ping_slave_stat =
>>>> +             FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_0_3, response) |
>>>> +             (FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_4_11, response) <<
>>>> 8);
>>>>         mutex_unlock(&amd_manager->bus.msg_lock);
>>>>         amd_sdw_process_ping_status(response, amd_manager);
>>>>    }
>>>> @@ -560,11 +563,12 @@ static u32 amd_sdw_read_ping_status(struct
>> sdw_bus
>>>> *bus)
>>>>         u32 slave_stat;
>>>>
>>>>         if (amd_sdw_send_cmd_get_resp(amd_manager, 0, 0, &response))
>>>> -             return 0;
>>>> +             return amd_manager->ping_slave_stat == U32_MAX ? 0 :
>>>> amd_manager->ping_slave_stat;
>>>>         /* slave status from ping response */
>>>>         slave_stat = FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_0_3, response);
>>>>         slave_stat |= FIELD_GET(AMD_SDW_MCP_SLAVE_STAT_4_11, response)
>>>> << 8;
>>>>         dev_dbg(amd_manager->dev, "slave_stat:0x%x\n", slave_stat);
>>>> +     amd_manager->ping_slave_stat = slave_stat;
>>>>         return slave_stat;
>>>>    }
>>>>
>>>> @@ -1182,6 +1186,7 @@ static int amd_sdw_manager_probe(struct
>>>> platform_device *pdev)
>>>>                 dev_err(dev, "mmio not found\n");
>>>>                 return -ENOMEM;
>>>>         }
>>>> +     amd_manager->ping_slave_stat = U32_MAX;
>>>>         amd_manager->instance = pdata->instance;
>>>>         amd_manager->mmio = amd_manager->acp_mmio +
>>>>                             (amd_manager->instance *
>>>> SDW_MANAGER_REG_OFFSET);
>>>> @@ -1534,6 +1539,17 @@ static int __maybe_unused
>>>> amd_resume_runtime(struct device *dev)
>>>>                         amd_sdw_oe_ctrl(amd_manager, true);
>>>>                 }
>>>>                 writel(0x00, amd_manager->acp_mmio +
>>>> ACP_SW_WAKE_EN(amd_manager->instance));
>>>> +             /*
>>>> +              * POWER_OFF_MODE tears the bus down completely;
>>>> invalidate the
>>>> +              * cached ping status before any failable step so that a
>>>> +              * partially-failed resume leaves the first post-resume ping
>>>> +              * timeout returning 0 rather than stale pre-suspend data.
>>>> +              * CLK_STOP_MODE leaves peripherals attached, so the cache
>>>> +              * remains valid there.
>>>> +              */
>>>> +             mutex_lock(&amd_manager->bus.msg_lock);
>>>> +             amd_manager->ping_slave_stat = U32_MAX;
>>>> +             mutex_unlock(&amd_manager->bus.msg_lock);
>>>>                 if (amd_manager->acp_rev >= ACP70_PCI_REV_ID) {
>>>>                         ret = amd_sdw_host_wake_enable(amd_manager,
>>>> false);
>>>>                         if (ret)
>>>> diff --git a/include/linux/soundwire/sdw_amd.h
>>>> b/include/linux/soundwire/sdw_amd.h
>>>> index c8bd8e1a4771..bf97c790c669 100644
>>>> --- a/include/linux/soundwire/sdw_amd.h
>>>> +++ b/include/linux/soundwire/sdw_amd.h
>>>> @@ -82,6 +82,9 @@ struct sdw_amd_dai_runtime {
>>>>     *   only OE was disabled; in the latter case amd_resume_runtime() restores
>>>>     *   OE only, leaving keeper and schmen untouched.
>>>>     * @power_mode_mask: flag interprets amd SoundWire manager power
>> mode
>>>> + * @ping_slave_stat: cached slave status from the last ping
>>>> + *                transaction that returned a response;
>>>> + *                initialised to U32_MAX ("no valid reading yet")
>>>>     * @dai_runtime_array: dai runtime array
>>>>     */
>>>>    struct amd_sdw_manager {
>>>> @@ -111,6 +114,7 @@ struct amd_sdw_manager {
>>>>         u32 wake_en_mask;
>>>>         u32 power_mode_mask;
>>>>         u32 acp_rev;
>>>> +     u32 ping_slave_stat;
>>>>         bool clk_stopped;
>>>>         bool pad_fully_torn_down;
>>>>
>>>> --
>>>> 2.53.0
>>>>

