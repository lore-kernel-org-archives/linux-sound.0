Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796146282;
	b=FtfVNmR3JyPhQVl9JmQsA27/oxjb1t9XdmZYvGJRUOAgJ+xgmjRAFOjEOJetdd11XNDT
	 e9aiWuZhPWfw7qDLpz9iF4CjylYTHrbHO41/MWQxpg+7cFNelXghD9Mnq1sN7obUBbUnl
	 PXz20QPYF4vPs3nP4PrUYrDq/e98qU8Z+EvU7ONXvYqAsPsZHIs+WyNWDr/WoWAOHncVN
	 75mYB7Qyh4DatCFlf+DnQiqhoKJ4Dw+1w8tuSMuFLA0dkkvtTCWXC/JVfwM5Fz9AoyCYk
	 og20TkexVgZ4sT4WurA8nPTwyHYbw47Q8QCPTNAiG9lxFnduh2b+fygHU5sCn3/DTAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146282;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=4NnEpIR7R+Sa0PStfOpd27QMV/U4ftDhqoaVXDUTYoM=;
	b=3H+axdVtN5uaZGBaWARo0glN8KuMtSisaJtPKATqxmm1KGgpFE0iXK4s0TxyjeX6bkFQ
	 IoLGZWPICpMPy2gJsERsOpioBjCOhyOaFwFJDuxESRmJJ8Ke/11xh4FwqVcMk242vui9E
	 KJEobnT1pEuAdXAJpnN5L2DkFgIzwVEmrPRHDPuKOxYLCmlEHDOGltuzgKFKjxxwzWmL8
	 p8D+OuH59kIVFtYAkGvim4imS+ptvvhD7WE5ls0GZwbeWe728iMYxsyCLhQ2diEGDx7jH
	 A/AcOvrV19JRB8gSKIaQ2NFhZ/6PClkLGVIGpsNySvSk0857NcBaYrIBAZpK48b2q2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XnjwoxTW;
	arc=none smtp.remote-ip=95.215.58.87
Received: from mta1.migadu.com (out-87.mta1.migadu.com [95.215.58.87])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5777606A32A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 17:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5777606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XnjwoxTW
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=jRyggntV3DML1K+KQIoLTZm+C3qtB9S14Swi8J04/ng=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796146280; v=1; x=1796751080;
 b=XnjwoxTW5VisoVUNpfH7mEtKtvl5flkq0RT1KTKHiDWmw1JK8x3nC6mMFFKH6UCYzwBpt0kV
 NSFzfIj7ZdJXBcueYXevKGYH3ppE1qNv65Cz528RbpcKnIhMa8q7rnYJgaZzhPCt3Bej5xONVxJ
 Lg0iyHFkHmuYhroQ9wwd5x08=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 00fb97c3fe7c63ae;
	Tue, 01 Dec 2026 17:31:19 +0000
X-Mizu-Trace-ID: 00fb97c3fe7c63ae
X-Migadu-Flow: FLOW_OUT
Message-ID: <59f99b1e-b1c5-4953-aab5-c6eb3e869f80@linux.dev>
Date: Tue, 1 Dec 2026 18:26:38 +0100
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
Subject: Re: [PATCH v2 1/3] ASoC: codecs: add SN622x SDCA SoundWire codec
 support
To: Qianghua Wang <qianghua.wang@senarytech.com>,
 Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, alsa-devel@alsa-project.org,
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Cezary Rojewski <cezary.rojewski@intel.com>,
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
 Kai Vehmanen <kai.vehmanen@linux.intel.com>, bo liu <bo.liu@senarytech.com>
References: <20261201025636.60506-1-qianghua.wang@senarytech.com>
 <20261201025636.60506-2-qianghua.wang@senarytech.com>
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Content-Language: en-US
In-Reply-To: <20261201025636.60506-2-qianghua.wang@senarytech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/1/26 3:56 AM, Qianghua Wang wrote:
> Add the snd-soc-sn622x-sdca SoundWire codec driver for Senary SN6220 and
> SN6224 SDCA devices (speaker SmartAmp + internal DMIC; no headset jack on
> the codec; HP/SPK analog mux is board-level).
> 
> PDE and FU paths follow the SN624x SDCA pattern (sdca_asoc, DAPM widgets).
> Bring-up only registers stay as small OEM fallbacks when ACPI init tables
> are absent; there are no debug mixer controls.
> 
> Signed-off-by: Qianghua Wang <qianghua.wang@senarytech.com>

a lot of the code is copy-pasted from sn624x-sdca-sdw.c, with only an 
s/642/622/ change and the jack support removed.

Can you extract common parts and limit the duplication? It'd make the 
code easier to review...

