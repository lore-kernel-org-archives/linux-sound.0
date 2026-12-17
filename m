Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.31
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797532973;
	b=IF6Wa20QxVL4AMUlX6wKHj0jwEB13KwPqxbTmzbkHvFQPZWqsUWnGDVb8AULI0De5o/b
	 w/ZdjujdTWEVOev47utSLXQkmPmJPj+GI+lfgWeKs+Ba5Lkqv3zytu/WJYtg2F0nt3ymU
	 Zw6DNFTybwJuk+zGLa/nUdFWYU2wa1K/Gapt2x4ItoaSfYRPWC+9jfueH2sW/JnjQBmZe
	 LYg7tLB9B14Xs5Lg3FE4kbpYAFsqoNAbbFdCFffDZiUWVW8XoOrsGrR2Jg4sPGI9DZbdI
	 zIZXJ+FsU6qoM2s2IlGeO1y/3Nu++c6OHSMCw9aCp0ZDO//scD2aDf2NY8DddGpRDow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532973;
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
	bh=Wg57S/FGU5cKHiivSzyGv+JmdzrMCSEdHIiqgfkSMJA=;
	b=X49/fyAFRYdARIUx7WF3VwQkVC1N0BNOUAQIKyqgTNwvmc9vi/jDvVRPxjf2L/uqwYCy
	 JxAVAVUrnzSxVd6QwMeNihCqomnpy3QOOGZ2nbt6TDHmnreB/fvTPANcP8iilIOniMT4q
	 i+yvdrXXo4+DPN5aiY77EAspbAM2OS+zhYMrqDvtTpzJXRwGIjaY3WQ4j9KOnAqOXv32t
	 ySHvCkfPHEa8Y4exRcvhNcsmXg5X4Gy/Ts4pGwi05a3w6bG5f7/+SeByod393nqIE9v0F
	 SrIALCrh5iOcWTQZbuTFhFU+CeONuRkuj9uL0EFwmnxZDIgcj+B46DzPOARkPT0XsFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dhfLDZDz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.31
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013031.outbound.protection.outlook.com [40.93.201.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3522606A31D;
	Thu, 17 Dec 2026 18:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3522606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=dhfLDZDz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GF1rzbJk+jS91YGAtFcnqTEQXDcUjJAnRQ26wNX6jsUmrj+MT2eNB3CzZA/6YROgu1w8oVN5bkSgUU2XfhoGn5EkLcf7xd4ekLBQKDoPAWHJjeF/XNxf9MZ740ImU0dGpznH9gMcKUVAh0l4VHIZm3jbRTBLRxrT2Iwc+FVLu8DH8QkfifKyLECWqhEWdtKw+MfMXyQbCxTyHp+0uIatS8X0rIXMM+V7KEm+41ljc43trLFTCxKjtUJUep+nDuD2TTOz1gk5yM6IPxgoj/vYxgU3O6Ets3uYiikwH9AJMEfI8X6divQgxLnaH5PUwST2iMrtH/SocxtqL81XY3SNfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Wg57S/FGU5cKHiivSzyGv+JmdzrMCSEdHIiqgfkSMJA=;
 b=X8ZqHIHxXXi85/7tJGa1ED6CwZdnvcW5uD07LwkvQSa7zptKPJHndl5UklB3dA8GoiH+4GvgmZZGY7KP2rVaCem+y/pU4za6PCX39x9j+KvFu+NEUEKJZQ/hKjt+VJRwpkIg/Z18zMGeA/P4rhuGcPIIuljEcKkdx5JxBNpoOPkcZNPhgM0L/NzkitP0pYePhVWdZS40Vb8zauQ0Ozqd7ScgPO/HOoxQcoY9LSxogKw5NfkmVAkvm3iN+/Fo3w/GgXN93PUnnQji2db8OGWXKruB3bxyrbhkrxvcBu292P6ngYVA23t+8ZUduJsoEi073bqCYVJcmd4lKEIvSIkcxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Wg57S/FGU5cKHiivSzyGv+JmdzrMCSEdHIiqgfkSMJA=;
 b=dhfLDZDzq1QYYWC7kjfmGKCXPnR15SJ5lSJZir65/jZXWIFislc6ypluT6smZIMqi5eBeUe9Yx+Jogn1FbiQE65rSS3xmhUkDFj77CQFckZX/8n+7MTs4anPR0boWwrB9sKF07xq+qud5W2mpEXrPr3KgShachS1dG+iFOAmeWU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by SA1PR12MB5657.namprd12.prod.outlook.com (2603:10b6:806:234::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 18:42:39 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 18:42:33 +0000
Message-ID: <6f24dd28-f335-47ba-a399-77cb459ff998@amd.com>
Date: Fri, 18 Dec 2026 00:10:58 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 02/11] soundwire: amd: add ACP7B/7E/7F hardware backend
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-3-Vijendar.Mukunda@amd.com>
 <88d88cfe-b4e4-495b-b5f4-70c1f10ae0cb@linux.dev>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <88d88cfe-b4e4-495b-b5f4-70c1f10ae0cb@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN3PEPF00000185.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c04::4b) To CY5PR12MB6252.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|SA1PR12MB5657:EE_
X-MS-Office365-Filtering-Correlation-Id: a813a689-5ce1-4fb2-d83c-08df5c6d831e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|56012099006|4143699003|6133799003|11063799006|3023799007|22082099003|18002099003|261022075727099003|261021135927099003|261028144727099003|261022105027099003|261022115727099003|261026121527099003|261026130827099003|261021133027099003|261026135527099003|261026140227099003|261021130227099003|261102123227099003|261009223027099003|261021121427099003|261021123027099003|10067099003|261022113327099003;
X-Microsoft-Antispam-Message-Info:
	MJbF0vmGM9wiUV8BhcWJ4cRoGHLUOUdV6T1chhsEa3LYRATHuyq9QbK3owwwYsHBxPBJZ0ssxLBL79eT26G0jiSfbsge7WzHAplWtAuyBNxm9DSxjJOLNwYDghi60FPUS88b4NXnmxhdI2PgvX+krAIAVbwbDMRNEX6vAylrNoFevS6uVNEj44NLGMpc5L+dabfiV+i/d+xESFcnQPtIac3OIpt1ZUCIdTcu80q+OP0lccdvXA6sU/4J/XDn46Kru55rm60EvDCnTBVa3BD/o78T6kiHpKkA/Dcwg3getQpT18ZJrbKhP6WDsonc/dwGq2N44VDxPiZNMjaMhRiGS1zW9+7Xxevm2UlUcD196JprfDyXrIorX2+UyB+maxO3UnLmTv8rWp9JtXPd+W1JNv3KTMc1Aqcpl41WNKYMy5dnWgNLkcPX1KWN0hT5agcrPzTyQWEeBmH0tS+oDbCp7pWESoY8+mCq8GNs19Qt0tQO8xvcvPGEwsI3gPvzMnLD683J9/+2y4pD71dnVNnnuk/wTNjuPNtJEJXlIbDxVAs+l6Near7eVmdnILe40GNlGdVYxCK1mOxuov1wUII6rVahL2oToj3St1jPs6RTAy3DWKHcW8awXyndFCoKsJ1flyt4oUHQWQQk/001QQ3L80O6VpiS3eSOHSc2aNRgEXM=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(4143699003)(6133799003)(11063799006)(3023799007)(22082099003)(18002099003)(261022075727099003)(261021135927099003)(261028144727099003)(261022105027099003)(261022115727099003)(261026121527099003)(261026130827099003)(261021133027099003)(261026135527099003)(261026140227099003)(261021130227099003)(261102123227099003)(261009223027099003)(261021121427099003)(261021123027099003)(10067099003)(261022113327099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?SmNiNEdCamFUamRaVWltakxBazJnNzNuR2FIRWlJUnNtQkZxb0gwOHV3blFz?=
 =?utf-8?B?S3d2bFU1TmNrSmZNRmY4TVpSd1V6Ymh6WUovQThOSTdDYnNUWWp4Z1g4VHc5?=
 =?utf-8?B?andrMEQxMFZlOFgwNnQ4SW1FN2FKeDB6OUMreXNsTFY5V05uN29CZmgxUmVv?=
 =?utf-8?B?YkpGT3o5KzNEb1dHMTUzS21YaDBYWWx1TFNkYlVBdURkUERBSlBaQVg5dENz?=
 =?utf-8?B?WVJ2aWdrK3paaWh5T05kZXpibThpMWtUWkt5Vkh6WjJZUGptMmlqR2hVR1JZ?=
 =?utf-8?B?eEVlU2ZRNXhiYm1BYkx3TXlzalBLaUJXcUJsaXR2cEh0T0hQTVVseTJZOU5H?=
 =?utf-8?B?Z3hSWTJSUURmUW1TY1dha2s2dE11Mkk2YWJqd2dMeFNOa2VLQmZDOXVHTEZI?=
 =?utf-8?B?Rm5pOUwyeDFzUmN0L25BVTI4MThVU0VUdHQvYi9mejFuall5S1VpamVLU1NS?=
 =?utf-8?B?cXBSSmxYd3UyaUpRbFB1T3JULzBtQXk4L0dXcDJRSXkxQVpGSG9xSThVWGcr?=
 =?utf-8?B?eEluVGZ3aWRJS2RWMjRFc3l3eHRyVVNLMVMxa3V5aUs2ak9yMTRUZ3pkdzk3?=
 =?utf-8?B?akNlUURrMVJYVEVnSXFvYjNRNEdCc2FoUFVNOVF2R0ZYcnFJQThtTkkxSkF3?=
 =?utf-8?B?dHJPNytLZDZsVFF4RzNzMWk4T25WSWUyRlNDQmVKc2VPRWNxWWNXcnZiVnoy?=
 =?utf-8?B?SitFcmlydDJ3OUVGT05nbnZQd3BLMzQrUHZhNHdSazhkOXkzd3hYWUZBZUhi?=
 =?utf-8?B?cDFIY0tyV1hheXl6WkpTQ1NLTmZEaDY2N1JSOVNTYy9Da1NUS1V5dkN1a1gr?=
 =?utf-8?B?R2RMYXNaaENJYWJvK3BlS2cybTdhK2kwVnNINmNCU3NQVXI3KzVpU3F5T0VN?=
 =?utf-8?B?MWlyUHFocmRxeTdSdmd1R2RXOENXOUh2N0orZzR6V2VJTHkzSE5nQ0RWNHBB?=
 =?utf-8?B?RS94MW80K0wwMXJWNnRBQVFQZ20xaVNzRWxtWm5oeVNzbG1lSlN5Q0xRS1lJ?=
 =?utf-8?B?WDVveVArNWcyRjJOV2ZBYjF3em41TTBTY1BsNldEekFjeDRYQUZWa0JyS3hy?=
 =?utf-8?B?S1RhWURsclk0YTlrbVNaZEZ1elZlVDlndU1HbGxaMk5SR20wWkd6SlIzSG5l?=
 =?utf-8?B?aWVhQk5mNUV2bGdodlhUc29KUlF0ZFZPYVh0NE03UmJYbXQrQXZmdmw4b3dC?=
 =?utf-8?B?MitMMFVnZEVMVEc1QjNFTDIzYkcvSGRsSjNiTGx4K3ZDZFV2T0ovK2I2WWY2?=
 =?utf-8?B?Y1pWcUx0R2prOFVZaE5YUGRvSDMzOWhqQWVxQ2pucUthQzdSKzRsektOdEpv?=
 =?utf-8?B?Um9VREFXSC9HcUhTWC9EZExUSm9TcUQ2NHF0bW4yN0VvSnp0cTR1OTVmSTc0?=
 =?utf-8?B?dWdYK3VHOTlUemltRzB6ZkYrLzgrVVZON0hLOFBNTlZjY1cvRGlJbUpDMW9m?=
 =?utf-8?B?OGdUVUVweFpWcU5RTm1DZ1lvaGptWjAxUVFFOG03N0VBSFJmampmWnltTXlT?=
 =?utf-8?B?S3h3a0RPUEFOdkJmaDJiMGMxYVRFemlRcWxWZGJ0STJjbVRmbUFmbzhtSnBZ?=
 =?utf-8?B?bWRpcXdObU44UFM1aEFvS1o2Wk5ZajFXaWlsSkJaTFYyc3ZBaHNMcWVTeWJt?=
 =?utf-8?B?aWlsYURmYkJlYTVOVExCbE1UalF5L0t1Y0lxRmhocUVxbWhFVzU3U1htWGV3?=
 =?utf-8?B?dEphYTF4eWg0WW4rZG1MU0FDUVd6bE91ZWhIQUtZdXM2MmZjOVRKb3NwQnRT?=
 =?utf-8?B?NUFBcGVFQ3VqQXZPZmwxVElPajVDV3FPNXdJcWNhelE2TGFYQXhjSlpNU1ZS?=
 =?utf-8?B?NUFtbUlLS0JuUEl0SHVRTkVEQXhveEJ0VG51V1QvS1B1dmVzMVFzRk5TT2k2?=
 =?utf-8?B?V2xCZnRENnY1YzFZRnA5Rys3YThlRmEwYWdJY2NZRXlzK3JEalE3Y2luWVdk?=
 =?utf-8?B?aVJwbkZOZzBMK05HQ3dWWW9KMFIvTlcyVDdVa3lYL2tiaWxPdkZmWks0ejdz?=
 =?utf-8?B?ME1zZVlCa1Z5MDhTVWZEbnVvS0tmalRIckxHYlFzU3hMS2U5YkpyUEVBdGhM?=
 =?utf-8?B?VUNESkVnV1M0RFVxZzhZRzZVa1ZBdU9OYTFLZ3dDTVZJUVZwc1B3WjJwcHpl?=
 =?utf-8?B?U0NYaVNsSXFqZG9wSWIzQ2JVZG0vU1A2Z2NQZ1VsK2N6bk5XelJONEZid1c3?=
 =?utf-8?B?MzhuTjEyNnFSSlk0NktZRGtFK1JzaGx6ZmI3cjZWb2dQLyt6SE05Z1NCRWVs?=
 =?utf-8?B?MkpQNWtwVjA5UUlEa1R2OGlGY2p5dENYa3FycUpsZnJaejk4MmNmajN0eFND?=
 =?utf-8?B?ME00clBIOHNkcFdKU3ZqYjBJaTBnTlNsMnN1RTE1ZXVyTWIxNmZhdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a813a689-5ce1-4fb2-d83c-08df5c6d831e
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:42:33.7207
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IW23HHYwqJBNTdqxIgOxTLZx9bB5kNAOcxEXL1HD0Yb39cjDgsy9Jq3LldZuAwap3y+Ku4IDClywa/NnUHRn0A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB5657



On 12/17/26 19:51, Pierre-Louis Bossart wrote:
>> +static u32 amd_sdw_set_initial_frame_shape(u32 rows, u32 cols)
>> +{
>> +	u32 val = 0;
>> +	int c;
>> +	int r;
>> +
>> +	r = sdw_find_row_index(rows);
>> +	c = sdw_find_col_index(cols);
>> +	val = FIELD_PREP(AMD_SDW_MCP_FRAME_SHAPE_ROW_MASK, r);
>> +	val |= FIELD_PREP(AMD_SDW_MCP_FRAME_SHAPE_COL_MASK, c);
>> +	return val;
>> +}
> ...
>
>> +	/*
>> +	 * Sync rows_index/cols_index and bus params from the already-selected
>> +	 * default_row/col. For dynamic_frame, these were set by compute_params()
>> +	 * in the frequency switch-case; for static frame, they come from firmware.
>> +	 * Both set_frameshape() and pre_bank_switch() rely on these fields.
>> +	 */
>> +	amd_manager->cols_index = sdw_find_col_index(prop->default_col);
>> +	amd_manager->rows_index = sdw_find_row_index(prop->default_row);
>> +	bus->params.col = prop->default_col;
>> +	bus->params.row = prop->default_row;
>> +	val = amd_sdw_set_initial_frame_shape(prop->default_row, prop->default_col);
>> +	writel(val, amd_manager->mmio + ACP7X_SW_FRAMESIZE_BANK0);
>> +	writel(val, amd_manager->mmio + ACP7X_SW_FRAMESIZE_BANK1);
> nit-pick: why not use amd_acp7x_sdw_set_frameshape(), or at least avoid
> to call sdw_find_col_index/sdw_find_row_index twice
AMD supports both fixed and dynamic frame shape modes for clock
scaling. In dynamic mode, the bandwidth allocator selects from
multiple distinct frame shapes — 50x10, 125x2, 64x8, 64x4,
64x2 — where both row and col change with the clock frequency;
compute_params() updates prop->default_row and prop->default_col
to reflect the frame shape for the active clock. In fixed frame
shape mode, row and col remain constant across clock changes.
In both cases, prop->default_row and prop->default_col are the
authoritative values at the time clk_init_ctrl is called.

Writing both banks with the same initial frame shape is a
SoundWire protocol requirement: the frame shape takes effect on
the link only after the first bank switch, so both banks must be
pre-programmed consistently before that switch occurs.
amd_acp7x_sdw_set_frameshape() is intended for runtime updates
after bank switches and using it here would obscure this intent.

We will address the redundant index lookup by using the already-
computed rows_index and cols_index from the assignments
immediately above, and drop amd_sdw_set_initial_frame_shape():

val = (amd_manager->rows_index << 3) | amd_manager->cols_index;
writel(val, amd_manager->mmio + ACP7X_SW_FRAMESIZE_BANK0);
writel(val, amd_manager->mmio + ACP7X_SW_FRAMESIZE_BANK1);
>
>
>> +static int amd_acp7x_sdw_suspend(struct amd_sdw_manager *amd_manager)
>> +{
>> +	struct sdw_bus *bus = &amd_manager->bus;
>> +	int ret;
>> +
>> +	if (bus->prop.hw_disabled) {
>> +		dev_dbg(bus->dev, "SoundWire manager %d is disabled, ignoring\n", bus->link_id);
>> +		return 0;
>> +	}
>> +	if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE) {
>> +		acp_disable_sdw_interrupts(amd_manager);
>> +		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
>> +		cancel_work_sync(&amd_manager->amd_sdw_work);
>> +		acp_sdw_wake_enable(amd_manager, false);
>> +		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
>> +		if (ret)
>> +			return ret;
>> +		ret = amd_sdw_clock_stop(amd_manager);
>> +		if (ret)
>> +			return ret;
>> +		acp_enable_sdw_interrupts(amd_manager);
>> +	} else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
>> +		acp_disable_sdw_interrupts(amd_manager);
>> +		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
>> +		cancel_work_sync(&amd_manager->amd_sdw_work);
>> +		acp_sdw_wake_enable(amd_manager, false);
>> +		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
>> +		if (ret)
>> +			return ret;
>> +		ret = amd_sdw_clock_stop(amd_manager);
>> +		if (ret)
>> +			return ret;
>> +		ret = acp_disable_sdw_manager(amd_manager);
>> +		if (ret)
>> +			return ret;
>> +	}
>> +	return acp_sdw_set_device_state(amd_manager, AMD_SDW_DEVICE_STATE_D3);
>> +}
> this routine doesn't seem to have anything specific to ACP7, is this a
> missed opportunity to move the code to common parts?
ACP7B/7E/7F use a completely different set of hardware registers
across the entire suspend sequence compared to ACP6.3/7.0/7.1/7.2.
The hw_ops dispatch table abstracts the register-level differences
behind common call sites, but the underlying implementation is
generation-specific throughout. Merging the two into a common
helper would obscure that distinction without reducing the actual
per-generation code.

Multi-link synchronization support is planned for ACP7B/7E/7F in
a future series; the suspend path will eventually require
coordinated multi-manager steps that have no equivalent in older
generations. The per-revision function boundary is intentional to
accommodate those additions cleanly when they land.
>> +
>> +static int amd_acp7x_sdw_suspend_runtime(struct amd_sdw_manager *amd_manager)
>> +{
>> +	struct sdw_bus *bus = &amd_manager->bus;
>> +	int ret;
>> +
>> +	if (bus->prop.hw_disabled) {
>> +		dev_dbg(bus->dev, "SoundWire manager %d is disabled, ignoring\n", bus->link_id);
>> +		return 0;
>> +	}
>> +	if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE) {
>> +		acp_disable_sdw_interrupts(amd_manager);
>> +		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
>> +		cancel_work_sync(&amd_manager->amd_sdw_work);
>> +		acp_sdw_wake_enable(amd_manager, true);
>> +		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, true);
>> +		if (ret)
>> +			return ret;
>> +		ret = amd_sdw_clock_stop(amd_manager);
>> +		if (ret)
>> +			return ret;
>> +		acp_enable_sdw_interrupts(amd_manager);
>> +	} else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
>> +		acp_disable_sdw_interrupts(amd_manager);
>> +		cancel_work_sync(&amd_manager->amd_sdw_irq_thread);
>> +		cancel_work_sync(&amd_manager->amd_sdw_work);
>> +		acp_sdw_wake_enable(amd_manager, true);
>> +		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, true);
>> +		if (ret)
>> +			return ret;
>> +		ret = amd_sdw_clock_stop(amd_manager);
>> +		if (ret)
>> +			return ret;
>> +		ret = acp_disable_sdw_manager(amd_manager);
>> +		if (ret)
>> +			return ret;
>> +	}
>> +	ret = acp_sdw_set_device_state(amd_manager, AMD_SDW_DEVICE_STATE_D3);
>> +	if (ret)
>> +		return ret;
>> +	if (amd_manager->wake_en_mask) {
>> +		u32 val = readl(amd_manager->acp_mmio + ACP_PME_EN);
>> +
>> +		if (!val) {
>> +			writel(1, amd_manager->acp_mmio + ACP_PME_EN);
>> +			dev_dbg(amd_manager->dev, "ACP_PME_EN enabled\n");
>> +		}
>> +	}
> same here, the only hardware-specific part seeems to be this one, can
> this routine be pushed to common parts?
Same reasoning as the suspend reply above — ACP7B/7E/7F use a
completely different set of hardware registers from
ACP6.3/7.0/7.1/7.2 across the full runtime suspend sequence.
The hw_ops pattern is specifically designed as an extension point
so future generation-specific additions land in the per-revision
file without touching common code. Multi-link synchronization
planned for a future series will add further generation-specific
steps to this path.
>
>> +	return 0;
>> +}
>> +
>> +static int amd_acp7x_sdw_resume_runtime(struct amd_sdw_manager *amd_manager)
>> +{
>> +	struct sdw_bus *bus = &amd_manager->bus;
>> +	u32 wake_en;
>> +	int ret;
>> +
>> +	if (bus->prop.hw_disabled) {
>> +		dev_dbg(bus->dev, "SoundWire manager %d is disabled, ignoring\n", bus->link_id);
>> +		return 0;
>> +	}
>> +	if (amd_manager->power_mode_mask & AMD_SDW_CLK_STOP_MODE) {
>> +		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
>> +		if (ret)
>> +			return ret;
>> +		ret = acp_sdw_clock_stop_exit(amd_manager);
>> +		if (ret)
>> +			return ret;
>> +	} else if (amd_manager->power_mode_mask & AMD_SDW_POWER_OFF_MODE) {
>> +		mutex_lock(amd_manager->acp_sdw_lock);
>> +		wake_en = readl(amd_manager->acp_mmio + ACP7X_SW_WAKE_EN);
>> +		wake_en &= ~BIT(amd_manager->instance);
>> +		writel(wake_en, amd_manager->acp_mmio + ACP7X_SW_WAKE_EN);
>> +		mutex_unlock(amd_manager->acp_sdw_lock);
> isn't this in a helper already?
This RMW targets ACP7X_SW_WAKE_EN, the shared wake enable
register with per-instance bits. No existing helper covers
this. The same open-coded sequence also appears in
amd_acp7x_sdw_process_wake_event(). We will introduce a
dedicated helper and use it in both places.
>
>> +		ret = amd_sdw_host_wake_enable_by_rev(amd_manager, false);
>> +		if (ret)
>> +			return ret;
>> +		sdw_clear_slave_status(bus, SDW_UNATTACH_REQUEST_MASTER_RESET);
>> +		ret = acp_sdw_clk_init_ctrl(amd_manager);
>> +		if (ret)
>> +			return ret;
>> +		ret = acp_init_sdw_manager(amd_manager);
>> +		if (ret)
>> +			return ret;
>> +		acp_enable_sdw_interrupts(amd_manager);
>> +		ret = acp_enable_sdw_manager(amd_manager);
>> +		if (ret)
>> +			return ret;
>> +		acp_sdw_set_frameshape(amd_manager);
>> +	}
>> +	return acp_sdw_set_device_state(amd_manager, AMD_SDW_DEVICE_STATE_D0);
>> +}
> again this looks like a candidate for a common helper, you've done 95%
> of the work but stopped short of making this code shareable between
> generations.
The POWER_OFF tail — sdw_clear_slave_status through
acp_sdw_set_frameshape — is identical between generations and
is a valid extraction candidate. The surrounding steps diverge:
pad handling uses generation-specific functions, the wake
register differs (ACP7X_SW_WAKE_EN is a shared register with
per-instance bits requiring a lock, whereas ACP63 uses a
per-instance ACP_SW_WAKE_EN register), and ACP63 has an
additional ping cache invalidation and CLK_RESUME_CTRL poll
absent in ACP7x. The trailing set_device_state also cannot be
included as ACP63 conditionally skips it via switch(acp_rev).

We will extract the common tail into a shared helper in a
follow-up series. Multi-link synchronization planned for
ACP7B/7E/7F may introduce additional steps into that sequence;
the helper boundary will be defined once that scope is clear.
>> +static int amd_acp7x_sdw_post_bank_switch(struct sdw_bus *bus)
>> +{
>> +	u32 frame_size, frame_rate;
>> +	u32 us_delay;
>> +
>> +	frame_size = bus->params.row * bus->params.col;
>> +	if (!frame_size || !bus->params.curr_dr_freq)
>> +		return 0;
>> +
>> +	frame_rate = bus->params.curr_dr_freq / frame_size;
>> +	if (!frame_rate)
>> +		return 0;
>> +
>> +	/* Wait for one frame period after switching banks. */
>> +	us_delay = 1000000 / frame_rate;
>> +	udelay(us_delay);
>> +	return 0;
>> +}
> this is interesting, is the delay to
> a) prevent a new command from being sent?
> b) prevent any status from being read?
> c) all of the above and more?
Neither (a) nor (b) — the delay is to prevent DMA from being
enabled before the new banked parameters have settled in
hardware.

After the bank switch response is received, the new banked
transport parameters and channel enable settings take additional
time to fully propagate in hardware on ACP7B/7E/7F. This affects
clock scaling scenarios — both scale-up and scale-down —
regardless of whether the frame shape is fixed or dynamic.
Enabling DMA before the new parameters settle causes audio
corruption, noise, and intermittent bus clash errors.

The one-frame period (1,000,000 / frame_rate us) was determined
empirically and is sufficient across all tested configurations.
The delay is applied unconditionally; in non-scaling scenarios
it is at most a few tens of microseconds and has no measurable
impact on stream startup latency.

We will update the comment to document this.

