Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796815557;
	b=Chn/QggMEL56twcVZEbKbRlmWCfCZuWEQ33yti/gYL35laTkBkveoTMDDv23OPNoCYbE
	 Tk3CYUuf43KqGX0yWzBPzFPK6CfN4+4jqhHJWajI13A+r4Hah6XVt7zDV1BZ1ziifSoiz
	 I9AGSx9A2iAoHBnccQ0PgsF4PWTeKZbDkZV4+jGsV4D1oc6XJ6BH6UPSNyx31QLL+eSsr
	 0qm0C2lcnU7y6xdppUnLTUKY876UFKqpQKeVB3ixC6gcsKDZY5AYC67/heXVReZoaknOp
	 QH+sMRW+AzmCREyAL2hhhqPshDQZA0rvxNztgc+rWAaLgB/Yx8+o3XpjzDdX8wkY9JA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815557;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=591rIq5qf3oc/iaJb/VyIOHbgnKV6zEKVBJy4zzPaAw=;
	b=OXmN06KNhhD0JtwPaaq52YTC7O8W4MdWy1kdYY95Q7LWJQPZTZmit1qJw9BNTuGuhsRp
	 cSDCqavA0CtS65yyKArjPh8W2TDfRCH2VFxtdndYkBn92fp3xaLzehncGjmVJX20LvOp1
	 8YvoaOSuViAZ7VuvIJLaVto3iwJqK/9EnbBa/MXE7AFfTOKSpULVVPkCgQRMR/vrG1vAl
	 zZkLAWah3Tp88orZbOA3cKok7N0WyrEIhyZMFbwXAJwvmiXsgq6IQvasC+sUZv8OBFpqe
	 F9wDXmnenmkII7mx1uUJECSO7gWES3DVfxxSbIgZG0x4xHQlWlilvlqfjC1baDHteug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=kQVqikp0;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=ErLf7Yzp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D94F3606A31D;
	Wed,  9 Dec 2026 11:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D94F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=kQVqikp0;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=ErLf7Yzp
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B99sRPi734768;
	Wed, 9 Dec 2026 05:25:37 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=591rIq5qf3oc/iaJb/
	VyIOHbgnKV6zEKVBJy4zzPaAw=; b=kQVqikp0a3Ar5LqzI+/4BMvElOBnwaaJLs
	B02Fymjx7QGw+mM9W20wZA/z5m6tWSXPZG8ETdsS8W59L4fV1IDBGsM/yNyY/tDU
	oQF2t5aW29XNlNt5Q0E/UIXwYS5B0K+JHxmB1tNVolkzV+UZyhOX6DnRHkjCsG6m
	EJcmE7eb/lSppl9Qf6LOFY2lsgTgv5+/juZKG5c/dFL1FHpMmjxEZheXb/bxWTEd
	UN5DsMo9ieBN5XmzKbenisvL8N7AjBce5q6cVuS4HQ05aqxm3sD21tqmDozCjNTX
	ob1L4ngGa26js6uP7sOBOWqaB12vhJ0c0oVos94QoXF8dc8IEKCA==
Received: from sa9pr02cu001.outbound.protection.outlook.com (mail-southcentralusazon11023116.outbound.protection.outlook.com [40.93.196.116])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4jcfx1x21y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 05:25:37 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=umRp29bn372DcEJZm3Xe2xrl+VqTuhb1KzsfvcRYIxXo0SiWGXTI0xQ3WAaNSmcUG7qjXHC+JvXMQ0oi3D9sGl8gT3Wu2DIgAtURadkNhY+saarOsGodYWAgmAw5VJX4Br8Y60aye4GFKFKXTSqtYvHkahsMoFrBWpDfsHFe0NE3qVumPlE5o7Bbpvq0eyEvEogAV9JB35CwIeAvCI3qBTxWlWfTWoNMTuztWsdoRTFlrMa3pbtgIovMtKy5cfJCviGp6TnLiSUjxeQn62XzoulgLCetojEzQuogv6fxt7GMfzpty40buIQMzd4mTDs4nLPDh84ttPMwrbmTKWuNJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=591rIq5qf3oc/iaJb/VyIOHbgnKV6zEKVBJy4zzPaAw=;
 b=f2ggPt4qd1zRVPi4A+P9QQ5TaifolxtfQdWvsJWvgfVVDRKhIUyCgKzDjNTEcASvorXfg01r1D/ColrzOYpwbZ5VsHaHQnbhhujjuLtq3LR9TT1ZyEWWCWzZy63PHuUrzMD3FGSsw7A7lVnl+h7sNmKmGWvHDkYc8wFnJAQ825c3Gvo8td0j7aY4uGNxV32vDs/rEc9iVgm4AfV5GFYgstMKWOt4Irhi4n3gtGbbEXGAl5aKEOfSiXssRxi1IPCKy7YbVM0gpUvddIE4t+ueruBKgKtxw0IErnc6j+mDl5bhRaMTXeiooPgmmziDbg+Go+jwR1VuUbQEdeqpPhWQUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=591rIq5qf3oc/iaJb/VyIOHbgnKV6zEKVBJy4zzPaAw=;
 b=ErLf7YzppXr9dwcxl9S01QKiOXQ9bJFs6QxAm+GuntXq2HVLOr4KpXxTJCxXKhx4mFVvM7tPfXWLuhvZ7evWeyXERF5PMpoNqrtbeb0sL+7BePq88OHicZXZZ53ozmzSsyXgvvdj1ojlOW5aZOmHUeae89Vp4uq62ttpaTs5iFE=
Received: from SJ0PR03CA0235.namprd03.prod.outlook.com (2603:10b6:a03:39f::30)
 by AT6PR19MB689518.namprd19.prod.outlook.com (2603:10b6:170:135::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 11:25:32 +0000
Received: from MW2PEPF00014675.namprd04.prod.outlook.com
 (2603:10b6:a03:39f:cafe::2d) by SJ0PR03CA0235.outlook.office365.com
 (2603:10b6:a03:39f::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.9 via Frontend Transport; Wed, 9
 Dec 2026 11:25:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 MW2PEPF00014675.mail.protection.outlook.com (10.167.249.182) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Wed, 9 Dec 2026 11:25:31 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id C6938406543;
	Wed,  9 Dec 2026 11:25:29 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id A55ED820273;
	Wed,  9 Dec 2026 11:25:29 +0000 (UTC)
Date: Wed, 9 Dec 2026 11:25:28 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, pierre-louis.bossart@linux.dev,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
        patches@opensource.cirrus.com
Subject: Re: [PATCH v4] soundwire: Add a helper function to indicate a device
 will detach
Message-ID: <axk6qNPed3BFypog@opensource.cirrus.com>
References: <20261207142447.2405389-1-ckeepax@opensource.cirrus.com>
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
In-Reply-To: <20261207142447.2405389-1-ckeepax@opensource.cirrus.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW2PEPF00014675:EE_|AT6PR19MB689518:EE_
X-MS-Office365-Filtering-Correlation-Id: 14a7a581-62e8-4607-7abe-08df55e722d2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|61400799027|23010399003|82310400026|376014|22082099003|18002099003|16102099003|10067099003|56012099006|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261021135927099003|261028144727099003|261102123227099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	jxngqPtcm5+HtqGstROBPEx4h5G64lTMszZkjR0mZz+3i5nfW3+NoupEhYL1LYrcWO4fpxPaGikkEYm8WMpW+u89SGRSEmCtH4KE9mCqreKVWuSZ+4HoXi0Vxk2xejhFgg8RKN38puiiaEhjihKe6eTQlHhPDdkAYU/wFlmKE97zzf468nZWjQxpsrW+L/kh/5sORQhg2us9w6zp7UIBSPjGB+KCZaLG3E4VuOqHrPzBEBzGCHOWau/PaqzQtfg7C1bfFeOQTDl78Szl59w19EmhLKXrCLLwNsermm5xODk9bEs4FYsdhMFN0psw7PKsPQ+ReKJmoKTfxsuyWvp9HqfuQXH22A6uEtxm20zkwj36M38QQu1xl1fdpKmpextX2pZDXsf/ymJ10Zwj1GriR+3d3tC7RT1XCjvoPxaSQFzpMYc8wNyBl+AGPYQy7Rr12CYr4ogTTMgKLepJZVlBBe5byDO2pYD+dvkk4nadm0RW3HSEz2p283GgnSDg9Ci7LbLbSgWRmsjVqznv0lVqLEclaGyyh8eS6bSSdH44MJLfLbE3bxErW57O3cIXmrOO7htQco56a0mJd3KIRGJHqctkRsLbYVjHy+QK0Cj1HS06XsDWiDdwg7y1KcEZW0DgnUh4SL6L1knlqvKkoeL99DCmFR9EQ10zpBGIu6XCEa4948tJUOTwaKlGuuot338g4fNh405RV9uzfXD1erQ/ag==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(61400799027)(23010399003)(82310400026)(376014)(22082099003)(18002099003)(16102099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261021135927099003)(261028144727099003)(261102123227099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TvuHV+8StO87/9WSt8cCEDeE4uYudOcw2kOE+dU3d6A6s3MMCyE4rgMLWiYl5w/yxvOe8oXoy1qrXuvtbsAhbRkGnhPTB90SDl/lI3J2agYMULDdfE/C8fJCI9cJzy0nRp0ACNrLbI5sFDeaWtfE7Z0IXiUjwLbTbxrb8v4IU6Eda8LNiyZEyoGKMlRlnbzmJ2EMVhHdwHIasr6s2SimTxVaJs4HrdkhL6ShWxPUSUkbZLvzfcgAw6tYzzB8+v6yZKhOV7JDgUsoRhC+CIqVHh9K+pHznQ/yQwi9ox3caTjQz7F4zw2eQ8VTzOuQTHN+gm1x5t2yP3BLN3/lSK+HUFZ9hwv58nuTcD5M1OiQiEfNzEonSrBARdyHfxVJ5R8Z0VerPtxde2Tz1b4C4AfzIXmuFtZCik9yDg9aCiswQzV/5mHHLk3Qg2DmUZkba0pp
X-Exchange-RoutingPolicyChecked:
	LNsPaHBfHzaGjImziT2xr0HRaIXS3zJM2O0oJWy4pZgJhjhO5xb992U/gTLDoAHvVmZrbOajVE+LmzN3I9RlAUOFCBWCY4MTwmEoxghuHoCYBB6mlagGZbGUfxa22bBiTuBvFF0y5MhHVOTAAyiDUEuMAoo23mu1aLoT0b39zs100CAhNV0CQa5Jvzwhts0Faf/UkeGvnhI/syAupHx5TEP+EwtfE/O9bB6E0VtTOMiXj/wq6VxJVS8bs0dIAbWkhZhEtjcSoA7I4JBuBcqHCkAhVfMdxaKTv0FMJb66BOrlugrRn7uLs7gjPP8WvX/NTYShsdkme7sPxqrfrxWPnw==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:25:31.6666
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 14a7a581-62e8-4607-7abe-08df55e722d2
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-MW2PEPF00014675.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AT6PR19MB689518
X-Proofpoint-GUID: vpurqkn8F_Kw_bvDq1kwW7z-6t80rfoS
X-Proofpoint-ORIG-GUID: vpurqkn8F_Kw_bvDq1kwW7z-6t80rfoS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfXwzWl0oSqRk/e
 4F1BAopKrG2csQc7adYHK7YZWvB+iaViR3lNf88riqH+UoNDWkCawCrjrbm3zFtI6Q4qVCENQnP
 4eI32JqWm3hsap3wS32BwHOmQaH0yY8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX3dSxhH4IPZb3
 BeDYGXMJzuYZE5OQbjU76VaRvL6WtjFDK7NpbFt9fQv2bU3RE+cICKWZigL6ZYsMVyflmLBne6+
 3KbHVTQ880/h/KXb56cWvb/pMr2lczt84Q1Re7M9+hoSTqbfTHyuVyemXkLzeO33oVPe27NJQJM
 KAiChGn4+8OuSf8rOoM+CAnk/VePDrT4m/I8n1f37fWgTRPTQz8GNbvtSrCD5eTU1Y1ir8IDcb2
 Jl660w1fXgn6SR15pAE1xAFNq7REiTHq/79j2ZQDU1iSHLD94A9cpG0nZDNeaJPVApbO6RlDgEj
 8RaG910eicEzQILlfUTFgo1LUh3DQ0oSc3elLjyEnPmMVzRaqODrEh+EQcGbliLHubqnRdCYCPh
 9msk1KiBIM0a8IcO9fIATxQ7c59PQJqSXsUrz3/qpzRm24J1PN9Zfj/zEtJxeEoxD1S+UJhP76o
 DKSpa6I1eLbcArOxLEA==
X-Authority-Analysis: v=2.4 cv=CeCdd7rl c=1 sm=1 tr=0 ts=6b193ab1 cx=c_pps
 a=z25wg6M6ordkgLtme/BZAA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=w1d2syhTAAAA:8 a=8FrqaPdBR1ClVkhdyBcA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Mon, Dec 07, 2026 at 02:24:47PM +0000, Charles Keepax wrote:
> SoundWire devices will sometimes need to reset themselves,
> typical times might include when taking over the device to ensure
> a consistent state or after downloading a firmware update to boot
> into the new version. Often such a reset will also result in the
> device detaching from the SoundWire bus, in this case the driver
> has to be careful. Naively calling sdw_slave_wait_for_init()
> after doing the reset could immediately succeed if the bus hasn't
> seen the detach yet, causing the driver to proceed attempting
> to communicate with the device whilst it is detached.
> 
> Add a helper function that a driver can call to indicate it is
> about to initiate an action that will cause the device to detach
> from the bus. This will reinit the completions in the peripheral
> for device attach, ensuring that the next sdw_slave_wait_for_init()
> will not complete before the detach has been seen by the core.
> 
> Reviewed-by: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
> Signed-off-by: Charles Keepax <ckeepax@opensource.cirrus.com>
> ---

nvm... Lee has now merged the whole of v3 series. I will review
the Sashiko comments and send an incremental if needed.

Thanks,
Charles
