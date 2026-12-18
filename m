Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586176;
	b=GJw4xESFCzGoUQ1kfrvtC0fw4drYMlIeUgxpYG+6R6l50zzIHPJm761crNZlZ1C0Xd8z
	 597bry6jzg2s1uKfnMiFUVAEjhvkGTkFTT2pAF7iZtNGTCwVbuuvRSm96DM9Y7hV2ExS8
	 ESa6UiionQv4sQwL5I1R66PssTBP7QWF5JYMPfr4BpCfRAurSZ3eDZ1nvZAYPbo7TvTzl
	 nT/zkV8rMJrON3xJVj5QKp2vzFsCPxPuFARYGzn7KwgPp4L8/ch+FKLz4DiFjCXROD91M
	 4XI5l0AAW9ewqiolVZUsAcrcWW3kBytQHBa5miTNUhvaMqtFIGsPrxAkT/LlIRkb/ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586176;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=JfO5lUtnNWe3Ah/spmgIL9ZV/2WQUEjpjowaMp0nwBU=;
	b=Li9vqKGhzkCEqAZmsuA+XmRBkEs5O0RsWeN+x1BNBC7xCLq7thYkT5XQePUyCzjkjSMv
	 olNALbsZteZi2FTruDWSRHGFmNtDt+SLiuqLrTRqNU8a8YVo4ELOAZUbINkkaC2NhptZw
	 6IHkTfSMzTeKORwX9KXQ06WJ+SL04yF+cFr/WYCW1NLyXp73HuvVMs7TM6Pz1AFeQUoEB
	 jvMnHmf6FtkHHwu/sbPP++JtqN8LmaJRfLRCHU2Y7Ag+qpUllVqZav+xHKR0fm8wMGzpk
	 AaxyNkwlRofz5rzFNtG9uTMcXj+d2CI2hlt93UkWGE2xsP986aqEane7ZZ043YhJeHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="icbv/2L/";
	arc=none smtp.remote-ip=95.215.58.33
Received: from mta1.migadu.com (out-33.mta1.migadu.com [95.215.58.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D72606A32E
	for <linux-sound@vger.kernel.org>; Fri, 18 Dec 2026 09:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D72606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=icbv/2L/
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Yl8FKz/CI0y2TnrHG1Vmq+WNmkK0pLmPpYwni9RzSoY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797586174; v=1; x=1798190974;
 b=icbv/2L/WUPMx2PXnC17tSQWM6nZDIp6Fv4xWvgPOvPkD0tkGzBI+hFhe+uOrO7BrhC28/zn
 TBQWgOca3Le5ygjNY5YsKBa+M//IZH2oZeRFgubbFc2BKNuUeb53zzLngqMnnRvgDRfhyVGGSdQ
 Y/LbLLAuk6J9iN98TEJXdHLM=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4457c6d4963c14f5;
	Fri, 18 Dec 2026 09:29:33 +0000
X-Mizu-Trace-ID: 4457c6d4963c14f5
X-Migadu-Flow: FLOW_OUT
Message-ID: <2a9838af-892d-4564-86c3-17fb8e047237@linux.dev>
Date: Fri, 18 Dec 2026 10:27:51 +0100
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
Subject: Re: [PATCH v2 2/2] ASoC: amd: acp: select RT721 SDCA codec for SOF
 SoundWire machine
To: sravisar@amd.com, broonie@kernel.org
Cc: alsa-devel@alsa-project.org, lgirdwood@gmail.com, perex@perex.cz,
 tiwai@suse.com, yung-chuan.liao@linux.intel.com,
 Basavaraj.Hiregoudar@amd.com, Sunil-kumar.Dommati@amd.com,
 venkataprasad.potturu@amd.com, Syed.SabaKareem@amd.com,
 Mario.Limonciello@amd.com, Richard.Gong@amd.com, Vijendar.Mukunda@amd.com,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 sound-open-firmware@alsa-project.org
References: <20261218083903.776845-1-sravisar@amd.com>
 <20261218083903.776845-3-sravisar@amd.com>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261218083903.776845-3-sravisar@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/18/26 09:38, sravisar@amd.com wrote:
> From: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
> 
> The SOF SoundWire machine driver supports platforms with an RT721 SDCA
> codec, but the codec driver is not selected and has to be enabled
> separately in the kernel configuration.
> 
> Select the RT721 SDCA codec driver so that it is always built along
> with the SOF SoundWire machine driver, as is done for the other
> codecs it supports.
> 
> Signed-off-by: Siva Subramanian Ravi Saravanan <sravisar@amd.com>
> ---
>  sound/soc/amd/acp/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/sound/soc/amd/acp/Kconfig b/sound/soc/amd/acp/Kconfig
> index 08577dfaae9f2..a3bff14026826 100644
> --- a/sound/soc/amd/acp/Kconfig
> +++ b/sound/soc/amd/acp/Kconfig
> @@ -158,6 +158,7 @@ config SND_SOC_AMD_SOF_SDW_MACH
>  	select SND_SOC_RT715_SDW
>  	select SND_SOC_RT715_SDCA_SDW
>  	select SND_SOC_RT722_SDCA_SDW
> +	select SND_SOC_RT721_SDCA_SDW if SND_SOC_SDCA

nit-pick: can you keep the list sorted by increasing part numbers?

>  	select SND_SOC_RT766_SDCA_SDW if SND_SOC_SDCA_CLASS
>  	help
>  	  This option enables SOF sound card support for SoundWire enabled

