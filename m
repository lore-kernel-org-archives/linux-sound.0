Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518764;
	b=MKty5gEPAlTXOj3PkJQECIabUNN1kWWVZvfjBpXf1tAYd56Mu1WBWXBc6m9vFnVISMQP
	 rKheBuiy/wq7hSdYBxwtJKFTPEYfhN/g8dwiQoLlkFvWAIvDmwoNQY11Izai6RUTpdpOc
	 GqGPfk0gW3+gQtDJCg1cC87jeVZnPcSJSLxQoNYaPy69CWXwmuv2j7g0lmX2LqHJk2Rd2
	 wBZPiqL9dQNmKQBsxJiVMIDq2tfCjCcRRlpZ39TzX82jm5LXsAsqg79C5+ngPt63m5C2l
	 8MK06JoqJLGxFU8T1R8OrVM4eQF2+pYLIOtokmcTR01UaFUT1JUlkWNZpnJW6E1OJog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518764;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VVy5F9+3FGaKS5N4k0n0aWt6i6U7FaJyc/z+dYVfvVE=;
	b=Qvw4y2jufJfezg7R51jl3uwTqdkzzgzPLbj4SkX3/8AdQqyGkKLJIrZCk1o5/zatpUPZ
	 N0L9IdQ4yHgUkx+wc0LsTOXHnHfLmmUIaCxTxazCNfFwTsRSSDMK6B9w9eSIbc0TMQHmV
	 LkAOIOGlnm5LZm733G0SsagxGl8W5TBZlvDA/MZpW6tzpdH95hZKDvsKjeFrmmD/NblaM
	 InrK2PsB7LkRJUWWkV+/53jIJAxQUkOapJAUWq3s0LY2GClXfCMXh3kq4OCBOnCJjhllw
	 Y9IEdTmixnmMFuk8fYpCwV/CHtc8vpBmjaIAxhK5wEAmLlIExYMthCfNVLwk2ZlEQRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iD5hxCHu;
	arc=none smtp.remote-ip=91.218.175.196
Received: from mta0.migadu.com (out-196.mta0.migadu.com [91.218.175.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48FA6606A338
	for <linux-sound@vger.kernel.org>; Thu, 17 Dec 2026 14:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48FA6606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=iD5hxCHu
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=4TV1R8mwVFjK4zYokvp0Jg/dbs7pO4VwPc+lX79LZbk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797518762; v=1; x=1798123562;
 b=iD5hxCHurc7SndqCkKPPwJldLDVR4ikcp7KmZyXsU7NWX2j+ML6s+oCRY+MdH/8J7ycdpe3b
 glKkMjQV0LHVMdDpgCrdHnFUuuRqsU/7SHjfuNYpslUD4T2Kzg59+XgAi7ut4g7gzGuV3GEIBMn
 0WT5C/RCF8S/1D1oTcVEZoGU=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 110a2402bdacbfa7;
	Thu, 17 Dec 2026 14:46:02 +0000
X-Mizu-Trace-ID: 110a2402bdacbfa7
X-Migadu-Flow: FLOW_OUT
Message-ID: <d35a1295-d3a0-4347-9efa-e8fff425d016@linux.dev>
Date: Thu, 17 Dec 2026 15:29:32 +0100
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
Subject: Re: [PATCH v3 07/11] soundwire: amd: add IO pad enable/disable for
 ACP7B/7E/7F D0/D3 sequence
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Poojitha.N@amd.com, deep.harsora@dell.com,
 Richard.Gong@amd.com, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261217111601.3595292-1-Vijendar.Mukunda@amd.com>
 <20261217111601.3595292-8-Vijendar.Mukunda@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261217111601.3595292-8-Vijendar.Mukunda@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


>  
> -	ret = amd_acp63_enable_sdw_pads(res->mmio_base, res->link_mask, res->acp_rev, res->parent);
> +	switch (res->acp_rev) {
> +	case ACP63_PCI_REV_ID:
> +	case ACP70_PCI_REV_ID:
> +	case ACP71_PCI_REV_ID:
> +	case ACP72_PCI_REV_ID:
> +		ret = amd_acp63_enable_sdw_pads(res->mmio_base, res->link_mask,
> +						res->acp_rev, res->parent);
> +		break;
> +	case ACP7B_PCI_REV_ID:
> +	case ACP7E_PCI_REV_ID:
> +	case ACP7F_PCI_REV_ID:
> +		ret = amd_acp7x_enable_sdw_pads(res->mmio_base, res->link_mask,
> +						res->parent, res->acp_rev);
> +		break;

this again feels like the abstraction could have been done in a better
way? testing versions in common parts isn't very good, is it?

And switching "res->acp_rev, res->parent" for "res->parent,
res->acp_rev" in the two calls reads like a big typo...


