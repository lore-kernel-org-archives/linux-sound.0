Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797005991;
	b=1bePPFLd/mFBnnIj36Q2oGw/1pOxBgTrMcRK6dFn6SL7SMpeTgprIDU+mGGq29d3RLh2
	 pmJUKzpB2gDnde3EVGwbuSITFpjvnWf2NdZcD3RAQvjj36rwuwGowSDA+fEID8RPOqfAA
	 lEWoEjofSot0Ef1Mr9+kT98sq8CyuSGUT+e6O8kQSqU1FWG40jHEa8na8r4jDpLkDFcer
	 o9QqG8f1jykD/blwllzJHrrzRw9+DV4Zfx5r5WoyRzKgtPYUXIDltnmfPbKvosbeOt9yW
	 H3CCFmcY0rwnHRzA9h9BNvbHfH/fEArnVm+mZPjjjfRPyCkPKZxoijxwpFne8zbDQQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005991;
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
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Reason;
	bh=/15cTSHi6YhzI6y6euS6RJkbCJ2Q18JH/ja8OK4QbKM=;
	b=B38Ykwidj0NxZNT1Kzh7Was3spmn4/FeDpOAjPEx3usOlFq6WcJ02x2H10fz4d1ppEda
	 +gIA0MHf9Piai7//4vkT9SL7xbhXHUFSP8sqhHNT0K46PTYuj1OIkjTF5zmeytM1dEmcG
	 66jJu8yc3+xY8UA/h6XbMyI00ytadq17YLzolnyV2E53nbOsRvOEcMZeOMgGWSPh5Nvso
	 HRd62jFYMblnu5oAGz80387jaX66LwRdPFWCWLWs7IJbPBRf/pDwA/fzzJbYzTsGjc8PQ
	 DyhZTDa7ICeX7NdPdWqH+8nIz1/eYYS49v75tfmHzutnmy0mosmt2VTdnEtGNdkuwRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=ITlUpoUT;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=VGoVgIHU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2428606A32F;
	Fri, 11 Dec 2026 16:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2428606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=ITlUpoUT;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=VGoVgIHU
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBFlZXh2128488;
	Fri, 11 Dec 2026 10:19:22 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=/15cTSHi6YhzI6y6eu
	S6RJkbCJ2Q18JH/ja8OK4QbKM=; b=ITlUpoUTgWKQAhBGTLaC1AELzaPxqMXJIT
	dKlt9KuOJCAzSro0Hm/BxQSRXFnkQITd7+TDwiJpFSENEJzGCh5vsu7Zp/wBV17g
	AxiqiYC562jPUdM+zklFnVTM8HNR2iKjP84ILxTbIeZnDma9uXxfHrFwNrfVyicF
	xEwcT2sk5OYcsQguErJ9abm3t0Ziq1ABG6wAWj5aaciJ22IN8v5ts2b/E1r0pHZ3
	rT+68ljP/18zGW3xkDZNeyLk6rCY90NY881j/nMWJP8QcbUZhjV8Joy1AM9XQE0g
	G4mPOne5MOvB4OVN0ir7VHPTR4+fVVfYXm8UxdUQ+PJeQpcTPkjQ==
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11023121.outbound.protection.outlook.com [40.93.201.121])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jgh0erbhf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 10:19:21 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T/rtbO6aZitcXWbScL93/vZMJcRYb9mSgK9dDHFOSzS6ozCybuh01fmfepMr1RGN6jA56YrxvsArGXrcVo0MfZ5uM8hPqqcX6h/4kQnZglaG6FUU2Pf4OIZPuw5n0kwOGLJxyjKvTCZWm/jH9SJdxa6ubVaTxYLPYkQnpr9JVzhzCL3R5ZOCj0tuqW49x9EfFi61qBRWU95486JylkoKsXMMT+6iKnQlU6PckbqL1cEA/IOvI5USl7TMho1nVXf6+Fl1skkT6D0CG9v5MBxZfaZbNbzNXARwARLeGXJVCC7TJXjkrBUy2pWYEyIdSecPTboEe2e3Tnq+56vVhQo+uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/15cTSHi6YhzI6y6euS6RJkbCJ2Q18JH/ja8OK4QbKM=;
 b=XF2KcUr5P8H0XzQm3a7FR47uBLhXQ7zxYT7y0b9TCKbauNClQiMf3rAH/d5oiCos1cEWnbWm/09nPPuRudslxpUeKUOxXJjXB/ux5vwScEuFpBUPpTK4kdmES9/7xoXLVOC0YgjTJaXo8518NfPTihl8ZWF5q/3fBcpckzdh2r9NxsFAM63HElt/jXWr8U402w0os1wYxuRnaO2UKpl287WveVzNW7voj1Kp79epKz5cVY/+E+cfxCs2I7tkHxByuvFsRgjWghdZWdF3CQvPPPIFHD9pzOUkG8F41zy6AgrgkIc/v8J7TzCDwWHU7NTbwkwLtjLL89fN09Z0fSyXPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=fqwqf.xyz
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/15cTSHi6YhzI6y6euS6RJkbCJ2Q18JH/ja8OK4QbKM=;
 b=VGoVgIHUVvF16kMDLwBxE/uVxoksUaZ5uiFHC33rPw/Y3fvnGBqcIngQKu1K4RG9l9QQ0FdjVYxYUQWrg7f+fhigCo8Lz2mQYuKRRg85sp7WlVw9EcycJrJUmIRtXkRwhDexnqhwlZB4njzFUsxrmP/GbVlgpRwc6lw1aNaxlyI=
Received: from BN9PR03CA0667.namprd03.prod.outlook.com (2603:10b6:408:10e::12)
 by FT1PR19MB991347.namprd19.prod.outlook.com (2603:10b6:170:2d::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Fri, 11 Dec
 2026 16:19:16 +0000
Received: from BN1PEPF00018074.namprd04.prod.outlook.com
 (2603:10b6:408:10e:cafe::4d) by BN9PR03CA0667.outlook.office365.com
 (2603:10b6:408:10e::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.10 via Frontend Transport; Fri,
 11 Dec 2026 16:19:16 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 BN1PEPF00018074.mail.protection.outlook.com (10.167.245.202) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Fri, 11 Dec 2026 16:19:15 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 62CFB406554;
	Fri, 11 Dec 2026 16:19:14 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 4C6B2820273;
	Fri, 11 Dec 2026 16:19:14 +0000 (UTC)
Date: Fri, 11 Dec 2026 16:19:13 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: Jizhou Tong <fqwqf@fqwqf.xyz>, vkoul@kernel.org,
        yung-chuan.liao@linux.intel.com, rf@opensource.cirrus.com,
        srini@kernel.org, linux-sound@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH] soundwire: protect the slave IRQ mapping during
 alert dispatch
Message-ID: <axwigU47KYxVAmpa@opensource.cirrus.com>
References: <010601a20218c3b5-523b454f-b8b0-4259-9b20-524c1d435465-000000@ap-northeast-1.amazonses.com>
 <a527bf36-80d2-43d7-ab36-93f51e39fd02@linux.dev>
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
In-Reply-To: <a527bf36-80d2-43d7-ab36-93f51e39fd02@linux.dev>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN1PEPF00018074:EE_|FT1PR19MB991347:EE_
X-MS-Office365-Filtering-Correlation-Id: 64d1cc62-7475-4b55-2bf0-08df57a28004
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|61400799027|36860700016|23010399003|82310400026|18002099003|22082099003|16102099003|261028144727099003|261026140227099003|261009223027099003|261022075727099003|10067099003|261022105027099003|261026121527099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	1MQ15BYklyRtPUBzEU0p25RtE7yZjWm7sm2tlSsVnpy2uKM8nPX1YtPz740lvrNt0LtWTFar3H5VRuxk0oNQCdiW+BICL4mLqpTmeLBxby0XFG7nyqJgPFjdMt665ZRng01aLW+JxJQQTgSRn6cUKk3yz7kNh1e8xA0d/H8qRpngthLzahlhAl4tg31/6z2SIHk5cEIUVgkqLr0hcYfdvRFzV/vhwfTcxLEh7zUdpTCjkj+fSCGQH/kh3w4Ni+5e8/zFG5hON/8SCaUC7lwGCYjfRRJykUGdtxTpIPSVUGMQpU5aUqQPs0vnimOE+WvHT/+FZzQDmO6Gv2os0bsA4BcZxebxI1In+B6U1itfpJmHzwLYKlwiHpisvKpJ6YL+GyVVR6OHvg8ARLErlwznNs4VlH6oFkqMcCIKuiyYGnNBUSkEcj7oFbEdoVu3oJA1x/qCil/2fZtiIniLukiwTr8eOs4JG2sXtuu1XwFSw7zPyLyqosN6p1OyYjPsQ4kqcDuFUbB1qhYlDzSa3GSIjyb4AogvjB3OzQyGN2zqTmxvF6F2K+QjvLXbXRMBTpBgmMYvm4AofgO4zmjpA0Y6mM3TztocdRp9NDBcimiKqvkyWtjxOvsRKrvc/5ehTntXJywwcFrSEe9aUo950qmTWJyVPmQVGAPgV6ruNnna+gvdQVUKxhA38AvCjNQzzBxDjsVRQtw/E/KKSYl9vu9OFg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(61400799027)(36860700016)(23010399003)(82310400026)(18002099003)(22082099003)(16102099003)(261028144727099003)(261026140227099003)(261009223027099003)(261022075727099003)(10067099003)(261022105027099003)(261026121527099003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1RFHF3h6Tkk/H3ZM81skwMf8mWMqk8PjY3Cl6WIhAyAHCcYBjTA4HE7rmsEmOVEEQeoXcXxDgx2yZcD0uQAzGmkRp4z6mfjxlw1s+n1XNT+NxJkCTMS6eHGqPiAoUJiSyz0A/CfHi0PfClSz6dWFQ5JsoPh7UqJcLpNUYBonMoFbniabbKCykXTAtceR5B3VkYmXk2YQZdDE07Q/wrm2H9w+xA9MxVOjr+pUvyY/FCtnpffI78IQSaAMlAkS2C5j75Rsxcy4nfqUmixtsLrsIM0OjYrpkZeM/dGsiuHck8VBvBAAzD2/APFVkZ5pYg4gJO06XrOu5CIVNC1q3zXCkECVJu/MmVY15GYTxzzsJ7f0hrDynLUelVRO7CfatfKJmSB30x0tyjSAyOOe8Ufb4N3Pn8VeBmS6tiZxDNjiC6BMaPElFPB7VoMeHApQUL3K
X-Exchange-RoutingPolicyChecked:
	AL2Dr+tETWL/Dm89WaiXG8SxiinRSkb7RUoMrLbDdPp7eB49RP94/SWU6k8rDKdmZsaeZ4rywuGu/0FusIh4SRD0O513an+luVFDisGgVlPp+D6XAUOY0SBzdfSk1RoQr3MvR16mSN5BNP0chPtgOAxgjFi/uLTKp/22PXIe2pkMnNXqJy98GDuLzXhELNZqF+SGL6pVC4uMjbMcR9NJ/TCru79Az2K3EPlnpUkHY2w0PZ3MpsB9zaqZ0JFazVKZNrITnXh6W/wTA9xRfUvVDZjuuF/E5MmpOlB5Qws9YjJGHQIJOJ3M8RyFkTzF/p/m6WyhdTyaWPD6fnd1xOf4Tg==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 16:19:15.1835
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 64d1cc62-7475-4b55-2bf0-08df57a28004
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-BN1PEPF00018074.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR19MB991347
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2NCBTYWx0ZWRfX54mvuQJmEkdX
 6fyIjZ4qQycQK8efqeedpes170lS9aiVJeH7PbStKoTr2GwhNgEcdHITYHV3KHFTP4GObLVtrpc
 QmobMN5qSyTwE+U4qO7e8f0/Scd6gMg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2NCBTYWx0ZWRfX97BhWWiMUl1D
 oexh3b8g/ocTHX09bpo+Gq1pq8NfZUnWZn2okDlfy0yldYFhxI6pY2iYIemW5k2xZzXEX/zZ6fs
 dgEpMF05rmyzmLmzkj+7h+juWT8SeZq9bBX0cT025Oand1xmbVXjHv6G14QWDrLNftsbVY4QZy6
 JyaAd5o9THJ8Y5BOyX0wodCjfd0pXfCDOtWJgvuZBHunslKpbzNtgjBn30OO04Hk4vGqPrqAMjY
 eSMSrBnufyc9Pt2OEWH51M3/Jo3yuVUzfIRCReWp+BUlm0wW2VnK3HfVSyvJ+8du+uom3KzYb+D
 OaiBrd6RUby9/ozlzsnRMqLPWLk1KkOfyQGAaCGPTfhI3xwrxxCWXU1WWdvVXr0zdzFXr3Ckn4d
 mgchbKHx0iR+JPehTmgLbHU2/sujRjIkspnIHqAhPpYEnehPG0NgfKXt746ajKneiZ0N9kxeXcx
 AIn4gZT8m4zoD7LRNzg==
X-Proofpoint-ORIG-GUID: MCyo3_jX-h7qRBIRXWpodA1wvH707cWX
X-Authority-Analysis: v=2.4 cv=TObQ2Fla c=1 sm=1 tr=0 ts=6b1c2289 cx=c_pps
 a=0rRmVCaqev1jNxcJeZKYQQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=AxoGQ4SvXju53SNSaRkA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: MCyo3_jX-h7qRBIRXWpodA1wvH707cWX
X-Proofpoint-Spam-Reason: safe

On Sun, Nov 22, 2026 at 10:19:49AM +0100, Pierre-Louis Bossart wrote:
> On 11/22/26 08:11, Jizhou Tong wrote:
> > sdw_irq_create_mapping() publishes slave->irq before it registers the
> > devres action. If devm_add_action_or_reset() fails, it disposes the
> > mapping but leaves its number in slave->irq. sdw_bus_probe() then
> > calls the peripheral driver's probe() with that stale number.
> 
> Maybe I am thick and didn't get the problem, but if any error occurred
> in sdw_irq_create_mapping(), a simple way to prevent the driver probe
> from happening would be to change the prototype and return an error
> code, e.g.
> 
> 	/* Create IRQ mapping now so the driver can get it in probe() */
> 	ret = sdw_irq_create_mapping(slave);
> 	if (!ret)
> 		return ret;
> 
> 	ret = drv->probe(slave, id);

The problem here is on remove of the driver, its just if the mapping
fails, its if there is a valid mapping that then gets removed. Due
to some of the oddities of SoundWire the device persists in the
SoundWire core even after the driver is removed, so the core will
still handle alerts for the device even if it can't dispatch them
to a driver anymore. Kinda an oversight on my part when I pulled
the handle_nested_irq() out of the sdw_dev_lock.

> > Clearing the number on release alone also leaves a window for the alert
> > handler to pick up the old IRQ before its mapping is disposed. Keep the
> > mapping private until cleanup is registered. On teardown, take a
> > per-slave write lock to drain active dispatches and clear the number
> > before disposing the mapping. Hold the read side across the nested IRQ
> > handler, which runs in thread context and can sleep.
> 
> not following either. Presumably on a release, the interrupts are masked
> in the codec driver prior to cleanups at the bus level. In what case
> would an interrupt handler start *after* the resources are released?

In theory yeah the codec driver should probably mask all the
IRQs, although not sure we want to totally rely on that.

Thanks,
Charles
