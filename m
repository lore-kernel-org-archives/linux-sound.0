Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518772;
	b=bjlptnr9dKUA905X07ASjIV/WJ7Syf7ZLi1gDBcsD09nLaOtlmg37QzrRv4uLZx+8qRE
	 LbGtWqzZlCqlj6TroIfcFiJ80+csHSYQ+VPII4SKT80z68kdbHl2NikrGzue5NsNiuaxB
	 +fPlgb/BQl+TUpHMS6I9cHpnS2DMeaPmIhd59MObTpBfPA8NKhJVFIqLZsQFS83V1cavS
	 yt8tOexpIG/uUyEhFN8tsFy9LHp3LlhbnXckQTM7Nh1Rui2yOIjDZqcX7jlp/iEv3UNtQ
	 oGKTEMasijBMHeN9984iCfsX3tndvJ4bJqXxo4im0NC89luz2W/hvWE/IGAivrDOJ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518772;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+h3MxrJY8ID2CNFeLVIHFzFM6vJEFJRZfitG+u8BauM=;
	b=IHfiUGpRaHPGREFNkRwPd7Ke5XLZY7f7P3tix7ADDRh9FoyyHT8TlFit1bNeB54RqNF/
	 G+ScmpbD/ytNfSCqQ/+EuNeznOPo+yGZBeBsBBmWWFh9S5Kmr4SQ4iBJUV7xMZmV+L9Tp
	 49iTjE4vD1jcWS/sKgjYAEYkHqQwFUZV71ygzEp2y8Qr2Pe8PichI4WTqKmqg1u1yZFL5
	 wODMBfgIxmWHL7WokBCK79v+cX4Dm8o68Pskmp3eTOkit1S6nxCg6WYqPhrpiDMTQAah0
	 AHfWlQZ/Sq2ncm2lA8dDkbn2NDOQ+DFTGHgdmmW5a1ZlOrmb+936S9egIOya96PpDdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pTMvjiRP;
	arc=none smtp.remote-ip=95.215.58.227
Received: from mta1.migadu.com (out-227.mta1.migadu.com [95.215.58.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 527E0606A337
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 14:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 527E0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=pTMvjiRP
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=l3RJrCuvjpcHrGpmZPWCyU593lkj8lI7qdDcRx3OsTE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797518769; v=1; x=1798123569;
 b=pTMvjiRP94TVwdqDRgBdTxr1HrsFrWHOup+1uoe+0Hq6ZLC7cHVn7cDiK5+1Jt+PA5x8b6Ot
 W3gFJBmkenslSDbaz0sGucKQ0D0cIwpOFkbDnMtCsW1tetvgyRlzF+RsA10S83WCxAtXXP/YNvD
 T7RlY60HpWvZLvQKniiYQ6LE=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 66ec19ee5874bc3c;
	Thu, 17 Dec 2026 14:46:08 +0000
X-Mizu-Trace-ID: 66ec19ee5874bc3c
X-Migadu-Flow: FLOW_OUT
Message-ID: <691d1a3d-3fd4-40b8-b6ce-a76b45c2784e@linux.dev>
Date: Thu, 17 Dec 2026 15:41:38 +0100
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 10/11] soundwire: amd: add ACP7x generic bandwidth
 allocation support
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-11-Vijendar.Mukunda@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261217111601.3595292-11-Vijendar.Mukunda@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


> +		if (mstr_prop->dynamic_frame) {
> +			switch (curr_dr_freq) {
> +			case 24000000:
> +				default_row = 50;
> +				default_col = 10;
> +				break;
> +			case 12000000:
> +				default_row = 125;
> +				default_col = 2;
> +				break;

dynamic clock changes with a 12MHz base is interesting... I think
there's been a consensus for a very long time that 12MHz implied lots of
inefficiencies in the bandwidth allocation...to add clock changes is
pushing it...

> +			case 24576000:
> +				default_row = 64;
> +				default_col = 8;
> +				break;
> +			case 12288000:
> +				default_row = 64;
> +				default_col = 4;
> +				break;
> +			case 6144000:
> +				default_row = 64;
> +				default_col = 2;
> +				break;

no 9.6MHz?

> +			default:
> +				dev_dbg(bus->dev, "unsupported clock frequency %u, skipping\n",
> +					curr_dr_freq);
> +				continue;
> +			}
> +		} else {
> +			/* Static frame row and column are provided as a pair by ACPI. */
> +			default_row = mstr_prop->default_row;
> +			default_col = mstr_prop->default_col;
> +		}


