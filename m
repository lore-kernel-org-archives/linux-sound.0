Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226600;
	b=Dfo35Y2W0N1508Sx8fjDg3EJyvFm5jig6okqDcfEkAI+DrdW6e34YSa434t1VKh2yi67
	 JtR5TVtPoJQ43tYoNkg9Y4CNC+MYXcAG1XfP20dxa5LXI4/qYPYw1T4XxMH5yNNOJGReU
	 TckuZH6xEs9bjv2SZNNH3XzUWtze90eRwuvfrNSvcoDFpqozVnt7Px+7uQ3Zf74jdkne/
	 5VYIP4k6GkyGeNM4zWVqjP2Ha7HlPyTut9coSVPyjiO0bpfSe/hu7XX84Z3MEnPywZVvg
	 f86R9Qp/ymFhH5ciMRVQpJ0nuTEh9GxyqspKC9s7eHGEft7+5IH7nTAfB6SgxBeZ7nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226600;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=tREeB6A1mSmwAq7L8vTnYS+3bStIvy2wJfQBLupo/bE=;
	b=mo97oo71Q1Bd/3P9C0JyUzDXFX1+2O/KMI+YARfgsE+oJlUbIooghv4Ll436bIS1FvRd
	 sgvlAfjjXnyfI2iFl00aiAswHZ4ryyI3bfLj0f/xFBTsqAvBCPl7GVCBrCsUutto3nn2B
	 +liAYaZyybu+lpVESNbMeVcs3FpGtEgBEvEklo2MXFhkt8Nrg32c0NZvIJrONoV8uWnMj
	 a+fHbaKVUU4qBYwx0vGWxzYQCjM7bxK6tI75WZmB5da+kSL1mSc1wiIhHu/YEXMhIU2Xa
	 wO5jiZqKxOJX2F/zjQAr1w65gfp18l+rWduureJKJJ6P7ZN3LF8GWKqcGY9kL+zD0bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aRUUoFPY;
	arc=none smtp.remote-ip=91.218.175.130
Received: from mta0.migadu.com (out-130.mta0.migadu.com [91.218.175.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B3E606A334
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 15:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B3E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=aRUUoFPY
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=h6DdDPGbCjZOJTvVZi9NjTzC/4v04Rqnxtb5NLLrC3I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796226597; v=1; x=1796831397;
 b=aRUUoFPYd+gqwlICaSP1fu14NCKkZ6PEodbs9Q+gTDt7StJRgVdGDUCJ8zG+Rx+jYlqc+9PN
 ebcoj2Vsiv3YTqY5Dkxr70beKKwVhPj+FXGP/Bb9vRX2ABCNizGqcI7Xfjy9Va1TdzX3szdiAin
 X3qwzIrMl5HaS3NRK/T9Fb2w=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a4a4d155b07cf216;
	Wed, 02 Dec 2026 15:49:57 +0000
X-Mizu-Trace-ID: a4a4d155b07cf216
X-Migadu-Flow: FLOW_OUT
Message-ID: <7b068354-633e-4b51-8e19-210400998b5a@linux.dev>
Date: Wed, 2 Dec 2026 16:45:58 +0100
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
Subject: Re: [PATCH v3 1/3] ASoC: codecs: add SN622x SDCA SoundWire codec
 support
To: Qianghua Wang <qianghua.wang@senarytech.com>,
 Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, alsa-devel@alsa-project.org,
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Cezary Rojewski <cezary.rojewski@intel.com>,
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, bo liu <bo.liu@senarytech.com>
References: <20261202022209.77448-1-qianghua.wang@senarytech.com>
 <20261202022209.77448-2-qianghua.wang@senarytech.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261202022209.77448-2-qianghua.wang@senarytech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/2/26 3:22 AM, Qianghua Wang wrote:
> Add the snd-soc-sn622x-sdca SoundWire codec driver for Senary SN6220 and
> SN6224 SDCA devices (speaker SmartAmp + internal DMIC; no headset jack on
> the codec; HP/SPK analog mux is board-level).
> 
> Share SDCA/SDW helpers in senary-sdca-sdw-common.c linked by the SN622x
> module only (SN624x unchanged in this series). PDE and FU paths follow the

well, if you introduce this common module, why not show how it's used 
for SN624x first, then add the new driver for SN622x?

> in-tree SN624x SDCA pattern (sdca_asoc, DAPM widgets). Bring-up only
> registers stay as small OEM fallbacks when ACPI init tables are absent;
> there are no debug mixer controls. Address review feedback on attach/PM/IRQ,
> DMIC DisCo handling, and MBQ volume programming.


