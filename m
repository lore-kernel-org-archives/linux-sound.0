Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796243270;
	b=QtXlfb0CaENn+WlVB2BUJwSdVYMrNolZgu/l0um2A3XoKq8Q41+AU9oFZqWiPNU1H3Cd
	 vIhz+YI/8GSyBY3Z4Fc9GhzUQ2EiRTjrrq6RyAo5EqTRYzSF/6+zRvfDAnFN0na+PdJAe
	 4LC8/aktHKpkawJpYsMDnAdlC+nQTUBEWMRYpkQTfOD4vYuEJPfRIvjpXvOIctNzoKZN3
	 y48XT8Be/FlWmEONQE6YqjzrKWqdQg5gW97VTLqo/msgwns9mLr+ZgXJLGnINi89QpwzJ
	 0ePxjLzSmc2KIQZxu5G+qokRZAXopnzEW7S15lhuskLRJn4zZH6cBheyD+XNgwrpqEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796243270;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=QQCPlt6Hye09XcnArYngfIrkGv1YSUwDAjQ2Z8QlkgU=;
	b=KvLRwqiT+rfJeeLuE0uOA3avW6vo/M2XSPnm79/8E13/Z8KFDKygjhhWVgZoqGP/KUGM
	 y8isyzPFspvzGNYGVS9J8GkYaPgvUVgW7pflvEp3pAiE7WlfEFwMVvBz416ZXhf0/ApL+
	 1leuzW7G1fLuODBvBfOIupqE9geUx0G73owayglneJ7R9jXvsyDU7S+MkE7FNwSu75OUX
	 i8UPV1dhbDbGAVR5u40E5Hs/OHTU6Mct69UaE/FCoKrleV5c9Y+D1b1fRoETO3RfqCObl
	 4B+cZPeGdjubIsAG/sGWOlS+Dxx15yTXKOCJYlfqdPbnC2N31HEbT/jJs6Y3NEq6fwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B83kOQVo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508A8606A336;
	Wed,  2 Dec 2026 20:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B83kOQVo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2851F000C1;
	Wed,  2 Dec 2026 20:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796243270;
	bh=QQCPlt6Hye09XcnArYngfIrkGv1YSUwDAjQ2Z8QlkgU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=B83kOQVoayyo4sldCrNpCO+bVZdi2aQXolCcbuv+Q4oZ1Ln53RAQDSn/GHyEwbvQX
	 RmofvWRahpfIUKXQJ1qdT3o5ACKEi8ynmD1bRQyEhxfq++TawGHaY28xF/n2rUX95y
	 EgpwN6fL9F+RWfOAEkcj054tCbrKTJdurtjFesRGA08ztTv42jGuCNM90KEJptI2s6
	 2d3x4c4yCTeKYqUPeiD7H0x6VchxA1YHaA2pK4x3dzCwyQzirDgklEAD0ilPP3FTeJ
	 RcbveYkSUoyATgJtmz6T04owtFvp4B41k2H9BRoiSjKHv9L9nmxo39a1brfRg/bnJz
	 Ddm3wlQuX5YGA==
Message-ID: <ee581a11-1c08-47b0-868a-d20e63db1909@kernel.org>
Date: Wed, 2 Dec 2026 14:27:48 -0600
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
Subject: Re: [PATCH 0/5] ASoC: amd: yc: do not bind the ACP when no DMIC is
 wired
Content-Language: en-US
To: =?UTF-8?B?6Zmz44OB44Kn44Oz?= <a18165943161@gmail.com>
Cc: Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
References: <ce2dbd65-e3cd-4b22-a3b6-e0bee23341e4@kernel.org>
 <CA+gYdc02a2XCdQV7E2xTp1prRgEKQ5c5tmtwiLQbePdNk83GUA@mail.gmail.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <CA+gYdc02a2XCdQV7E2xTp1prRgEKQ5c5tmtwiLQbePdNk83GUA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/2/26 14:23, 陳チェン wrote:
> Hi Mario,
> 
> Thanks for the pointer.  I read f0430838 and checked it on this platform.
> 
> The fix is already in the kernel I tested (7.3.6-arch1-2 carries it via
> stable: pci_pm_init() calls acpi_pci_set_power_state() and
> pci_set_full_power_state() as in the patch).  With it present, the ACP
> function 0000:06:00.5 still behaves the same:
> 
> - 06:00.5 and 06:00.6 both report NoSoftRst+, so D3hot->D0 does not
>    reset them;
> - BAR0 stays at 0xfc580000 across pci_enable_device();
> - acp6x_init() completes without the PGFSM timeout that a lost BAR
>    would cause.
> 
> So the BAR-loss path does not look like what we are hitting here.
> 
> While checking this I also found that an earlier observation of mine was
> wrong: the claim that the ACP block reads 0xffffffff when unused came
> from /dev/mem reads.  Those return 0xffffffff for these MMIO ranges
> regardless of device state - a known-good HDA register reads the same -
> so it should be dropped from the analysis.
> 
> The reason the function should not be initialized is not its power
> state: nothing consumes it (no consumer in ACPI, _WOV is a template that
> always returns 1 on this board, the machine list does not match).
> Initializing it and then gating the shared audio clock in acp6x_deinit()
> is when HDA reports CORB timeouts.
> 
> Note that this v1 thread was delivered split: the submission path
> rewrote the cover's Message-ID, so the patches do not thread under it.
> I reposted the series as v2:
> 
>    https://lore.kernel.org/all/CA+gYdc1s0cfwMe2an5T9-LFHe99v+uGhQw=+ELYk95NvXA2+rQ@mail.gmail.com/
> 
> Please review v2 instead of this thread.
> 
> Thanks,
> MuXian

OK, thanks for confirming.
