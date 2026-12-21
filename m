Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.65
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797835729;
	b=apW5NExUkBKFfFWYwP/zfyr1sglht3hwKQUuSN0ODPltNr3cEeiBB2qpdaZE0Wr8PsyX
	 cYO/3GaY3aFWd87yQfNpoN3ZI00/xaei53scA5zgvHHKJe1K6fux8N2t0RqdJA+TOHRxI
	 1GvXDj/aJkOk6qwRRBSi0GKZBoSjveEaAv6v7naY6SQMt1fJ9S/uQ0fd2Z7xVWxkeFz8f
	 hB37vlIeGifmEKngwIvfa6gdfZvN7PoUO6YQ+bPO9Vq+Iu5UAzniXmwaEo6UlypiIRX3S
	 Ls8qccBzOsT8GeHb1TGbOaGc9u18AcPQr7x/RMUKxHTWLmVqzxCWHr1EtC7f14joesA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835729;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Content-Type:Date:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=FqKnxGNN5uHAm3Fw9kIDaFmpnm50s2z7qpiQuodOtnM=;
	b=H5+z58Sn49GunQGAeC3vty/8ss9ilCMs+Be0uFIzVWoa0NiGN9LlrPGQ++aYQVTO0VWf
	 M6SLt9mG0RbVQks+M1x1tRiHfR+g0EzA15U3OoNLxluUds3pjavIxvWbpx1h/NEVCQd5v
	 Uamn5nHADZ9fnFw/DCa8FWRqbaKIx0tQeT3HRClPWubevimxbIzQNa/kKRyICtVVEMpi7
	 AjqP+29FF1ouAXLWQ/+OEU0BmPjPLW5BUtIy9dUv8OkCGMpTFMm1Qtxvf3GGzZ6NYLXfp
	 YkwkzUdAb8vSb9TuDQe2wMSzZaPqaXdUMPMm7EMM3WSXFeJQZZOFy0B/tTPmq3KKzIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=renesas.com;
	spf=pass smtp.mailfrom=renesas.com;
	dkim=pass header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=pmEzNWDe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.74.65
Received: from OS0P286CU010.outbound.protection.outlook.com (mail-japanwestazon11011065.outbound.protection.outlook.com [40.107.74.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4361C606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 06:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4361C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=renesas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=renesas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=renesas.com header.i=@renesas.com header.a=rsa-sha256 header.s=selector1 header.b=pmEzNWDe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G2LcLQFWfq87Cf8o5SULSTnatO1AA8uD6jnCO23hHLEyBAf5RMcz12LusOySULQGK+LH91MclIiGtcO/fX56GAA/VoA5U3zg1ALVQfYniHvTsdBASvz2FjjAFi3ue9mgeYSWrbzkAvXAsv8As1x6WFgGTh1BFh40PcWcQnKTK7uXbF/8NurO3rYzYC/x+1ABCGkq/waTKZX26R+BPNLFY2fTY231XmrXXqTRnrowUEi1yw0fecKYp6nnuHnVL6DSdDmpZxTfTUVjlUqHFLwODPqMup9ZYJnbIvSi1/bZ94aquTqBM0Y4q7zoMMgCuqv/ErpUCv1VzoAwlJKdV7Ud0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FqKnxGNN5uHAm3Fw9kIDaFmpnm50s2z7qpiQuodOtnM=;
 b=Si7lILZmVBog8WLthyr2Gx89bFBQK61hiW8kuIPV2My7FNM7vJx3Wgi6chbbAJPF4oCONOzS0Q8a51hlPGwShi5l6HRvK+cFnZZSxtpE/EWCA3GbwugLugGqGUCz+xje/8vvRKTA6oiXikaPUc5Fpap6KGROLMCIDxA4F5OT7elgPjmMY7WJ2wmLfNoYOBbGbHRNCY0kaIsVjpc9p6CIhilXQUXcftatTf+y98lRv/Ry8tYD2KdrjjDBApmNqJLsHUrWAjjhMmyZXbp5Zx/9Q7WP3/M0QHVoGJuFIoDaabqfNAoG2Ba6y8ln3C2rhOOjeXPcBjaxHJceLA5GuZJ/fQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=renesas.com; dmarc=pass action=none header.from=renesas.com;
 dkim=pass header.d=renesas.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=renesas.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FqKnxGNN5uHAm3Fw9kIDaFmpnm50s2z7qpiQuodOtnM=;
 b=pmEzNWDeQwuCtRfq4zKMFpW9HFDCMztXrEqzVuQpxD7YU2PLaJWJfY/CyBdYe7tda55FZJujm+ipvyxPrVzCGRwt+D5ZzlPyYgH68gKz3mLiJ79/7rHsHmnMo3NtNA74z9qO/nEm21KGid3zy+/u4DziTHIuk4xyYC1BOhRdjo8=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=renesas.com;
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14) by TY7PR01MB13682.jpnprd01.prod.outlook.com
 (2603:1096:405:1ed::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:48:41 +0000
Received: from OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180]) by OSOPR01MB749128.jpnprd01.prod.outlook.com
 ([fe80::6a3b:d29c:c743:5180%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 06:48:40 +0000
Message-ID: <87jyl3xh6g.wl-kuninori.morimoto.gx@renesas.com>
From: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
To: Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org,	Alvin =?ISO-8859-2?Q?=A9ipraga?=
 <alvin.sipraga@analog.com>
Subject: Re: [PATCH v2 00/26] ASoC: add Card functions
In-Reply-To: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
References: <87zetzbhgf.wl-kuninori.morimoto.gx@renesas.com>
User-Agent: Wanderlust/2.15.9 Emacs/30.2 Mule/6.0
Content-Type: text/plain; charset=US-ASCII
Date: Mon, 21 Dec 2026 06:48:39 +0000
X-ClientProxiedBy: OS0P286CA0149.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:604:16a::21) To OSOPR01MB749128.jpnprd01.prod.outlook.com
 (2603:1096:604:4ba::14)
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
X-MS-TrafficTypeDiagnostic: OSOPR01MB749128:EE_|TY7PR01MB13682:EE_
X-MS-Office365-Filtering-Correlation-Id: f3919a99-4cfe-4541-1d6d-08df5f2e723d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|56012099006|11063799006|38350700014|18002099003|22082099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	cSBuvaXm9M8TD5IMXOklJUbqRRCzv/MEB39pOLXH7DCud0OS9EmJU8mSEd2HSjDbZKK0aKgvScoiVbToyGzBtZPQUE1BhEQjXuprpkU+Tkn+r6R37x1WP5380SkCLWQx7OyqublsqxZpFL0ogcwTqdA5zKnUJBFIjv/Yv2IIT4MTsuxa7Q1ZeM42uROJChWSpvh/LJRXTaGk4N5+AZyshX6EW2cWPtBD9WFTwRr07HuQBM7/cp1p1pn6W0bQT99RMkp+U8unXLgWgQYW/yDR8mQTEFeLtpngHZa3Owy2uTkMcKCM1uOb3lwVtRajc6tYE1DB7G42U6S0fxO0gxasrZMFp485QOMo50CSAhEEDDdbYLsjepPztOYPONOY9xqAF3K6zpXDXZR3sIALRT/8XblEQipNVooOERjtSwZAK6JvH0CoR+O2cZLI769+1sNlc5BArueTrapjS8Q359WFWnm9OFAnIl20tEAX2bg8ZFq8qVgGOBN+n/asOKUmZc60V+IaLxeKQlrsh9rSRy/ZJ4YAil6wlS/wDLFnXZmkrv1XxrdkfBS7PjtvuOb3lq4rZC8EPJksqvh53S4PApxSJVtSqcr0J1TcdcDmy7OXm7YB9jvOpNH6OWMAscReRF3cd9YzkbM+Qw6GWBKI5FfLfWjaWEZ/Ba7gMSjxtymYrw5GXQo1WVwzGIhzN2MVWUT1bHyqIMyMv9x8Hqpzqdu/wkfzTADBgl9VXnUVxKkX2gQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:OSOPR01MB749128.jpnprd01.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(56012099006)(11063799006)(38350700014)(18002099003)(22082099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?lJSpyT+zW6I1S+Yz1o+fSGYg1rqKmmBSzYuKp7QuTVsC4gZ5ppgEhEMA22Xl?=
 =?us-ascii?Q?BSWCg3K4/r+Uc/qaEwI5B2LaZkARDuXFEEi8QvES3N4LM7GFq8vCzula8Fhn?=
 =?us-ascii?Q?QC4hCdWJU23nYlqR1ZzpaXos1C+cB7cq798L9MVDaFj76gKEh7WEftO0KW6y?=
 =?us-ascii?Q?SudLXp3zqnErb27YeoLnTGoHu1V0dWCWerbHUrvhi4TFUNBID8F1d2uB2SOI?=
 =?us-ascii?Q?U/UUXhR3Ok5SpP87YuTjQgKYgeLMnxQFlBy/rP8bWxS/2eX2cYyu/A3JiZen?=
 =?us-ascii?Q?IpgkvJmXDngHb4+5VYm8GxTa+7G0NnashQZjIze3RWtb6hcI8GFYyW2dxC62?=
 =?us-ascii?Q?s4GCP+XSqCDW1xWBPhp7ZuiII6kAyZIx5wH48UVRdWIoT64sawoawG4QzmKj?=
 =?us-ascii?Q?Hlnc8hkWBPnC5GY44D9xKmi8Y6VEyxZx8o8Tpr6jH/bpMSX5f/kVV4KReN14?=
 =?us-ascii?Q?02A/5e2rDF14MXBFJnGHpzeNhHDrJbYJvWQxhhlLD4uFoQf/zTphr/WCmOlk?=
 =?us-ascii?Q?5ztNUDocMgnytNzBo9vPPFRkuNFIHZiU1VYNA6TnVXuY73EOSa+mw1kyHHzF?=
 =?us-ascii?Q?QXZZj+kyE7gWHCQVi6hKu9X2vOcpY0wIBkI6yHlmY6rZOo+tdQwObSqSLn9N?=
 =?us-ascii?Q?+jkESWvHkNsobUIcnk4MPzAYiwPsSL/Hbd/jtzsvX5HxSNVoMGVDXxXUbiHi?=
 =?us-ascii?Q?5+Pf+lJgL0wXBUhFdyqq0n4CaIpYKqtSvIaMj81pLuujYgAKnOx8YkOlrgnl?=
 =?us-ascii?Q?m1vVdgyd/RkLb0UpqqqTJB0gHYD8QmoIVvL1q+Mko2iJaLDMRa3F80CfLn1V?=
 =?us-ascii?Q?GAO9r3xfrkFT6dT6iDW+dpfJ4T40vBZzm7sn9MB5f+pedfv36USCl49fpqDk?=
 =?us-ascii?Q?HIvoeWXXEy/mR3yMF3qpfk7Jfebaj30hH8lf8R8jTHtbLS+VQUoAF5bSnVva?=
 =?us-ascii?Q?Gl5/4wgIauoTHs9XQ96PCkgdCa7+9uV2wwfIPznWGjzEofX28hb3uVEpqNQe?=
 =?us-ascii?Q?lGFf9Mc4L7wqKyw57UwkusSc0HBqlwaNAqicHNAWfwLoQK3UzEe2lDBgXi38?=
 =?us-ascii?Q?gyOD5uzzRGerlCrRZyDyVAWjIY6Lj0Ge1rUKNTSZ1ASaY+Lko3RgwnqBAsQF?=
 =?us-ascii?Q?J04UqqxPHODRHmSLUDIEifT/OZktc63OZbZGcPIrUL+om8tWJVespVRd5Q7O?=
 =?us-ascii?Q?Sz2xUfcIUA6uAYvmKTCFY55e0vWCdzaIl852bwFsxzV5ZU7BJn0Bi0S31mA1?=
 =?us-ascii?Q?Vw73wfDekuEkEJX/oaKbf4us28/koIykb+U2Ifj78BBI9V/xhAixi5xiePsS?=
 =?us-ascii?Q?lWVdvsWaDXAqgs6D+pOu6Kaeab4ZKg/cMzooH4Z2GSWh8a4a33vw7HT5tan5?=
 =?us-ascii?Q?V4vJemNsE1DGNTv8YzuC2sjopUUctHDG8fktNRoRBvfWl+RY9IIWqg3Q/RJl?=
 =?us-ascii?Q?6e+oTADTtlEnZfJd0q8BzswpWqvAk/zsDDfvBisSGuRuk6WzvA6IXBApxq6r?=
 =?us-ascii?Q?pQ6bBWyAaVy8tTikRmE8DVL2I7w+in1qxLnNHeoBRNKczW5r6Gz7SCQdRpOF?=
 =?us-ascii?Q?gDMmKrCKk4fYyXbMyGNG64T5fWozyXUVebSG5AEmy1rs6l7g9Ddhf3Phk+Y8?=
 =?us-ascii?Q?dHf5lg9dxnUBXxDOP5iQKqGPsDUJK1kOQK+3722UivxeWt9lOaz7k4UlqLhr?=
 =?us-ascii?Q?uaDsZ+8TUuiyJLeCe+CWb+FNit8B6Zo+R0a280B4BI5E/TWTDG+VevyTm6LV?=
 =?us-ascii?Q?+CLaeh4Aeps21wMm8v3DiMJRCuAFYqNsNwZYgwKq128hgjAsne1k?=
X-OriginatorOrg: renesas.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f3919a99-4cfe-4541-1d6d-08df5f2e723d
X-MS-Exchange-CrossTenant-AuthSource: OSOPR01MB749128.jpnprd01.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:48:40.1008
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 53d82571-da19-47e4-9cb4-625a166a4a2a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WRCs2dU8/f3HoTYFVWNvkGGTUEJpS5zA3rKBMsMgiZ3uzF65LVUlxmjkU9BBrtdrPlYjytGST0kCh+pWWXSP5HbK2xMcI+qpctkilF7gnF1pVQpBI+RCJKqd1sUSq2zO
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY7PR01MB13682


Hi Mark

> This is v2 patch-set
> 
> I'm now posting ASoC Capsuling patches.
> Current status, and this patch-set postion is below.
> This patch-set renames each list name

Some of sashiko review are correct.
I will post v3 patch in next year.

Thank you for your help !!

Best regards
---
Kuninori Morimoto
