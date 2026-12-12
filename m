Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071017;
	b=xDWwZ+erBU96prnO1F0UXyCwZAvbKMkWaziD6xWf82yvkbG35ptnm3XRAiqZRokqQJMY
	 0RMW7zD8/rgDpnLHpj8x+ny9D07LdR/ANtYKuZMJazzRbOdwbjt6uCS4Xm961xWxijyT7
	 hwUT+c57IWHgEeC2VPDmli+t0N968jojYhDdxXMirs/8Zzwct0DHj2c/jcf+uvzygYB65
	 d+euZHDVCHDdDPsDi4evN8pfVgGJjRI9q62bcfkCRljRuwu4MIUlKts6vWKOnTMGbhrhH
	 2EcQ5xZYNmwulOcxtlVrqcOHaAb/GJPpg+eyG3ptERdPYiDS1xZSLyYyVuqWjd/QfQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071017;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=1UPZzgevJBRDqogf3sAz6lcvWLdrS6lHjSZCOgiH8Wc=;
	b=LxK2XGTVYs2tBhsbA5BQtppHlZoQg60ew+310T0RdjN+9tj2u6Y/q6VQE72adFCj4nId
	 SLqDMG2K1a/PBBivnlyDF65CxyKdzkYNAle0Ww9LdyALboR90Bu6FAtdPQ+4I6C0pl//j
	 /zMWsd3LFygwIRzsJ6cobX0/Fj9tE/gqAFgrm4F9FbDvNrKrMhpdLFEGTF7+k/NsfMuRS
	 gv99FlXOdWW5Cqg4CMhm82q38zTkPgLG8PNF+nPWXwyqVSijMEDcNOv0WQVRndwEw14Q8
	 wWNfVFIrihVWKNCBNHaMIfwOxiDiMKm4ym5anpO754rbr6GFSKak3dhBx03pybgudFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Dcqc7B9M;
	arc=none smtp.remote-ip=91.218.175.5
Received: from mta0.migadu.com (out-5.mta0.migadu.com [91.218.175.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161B5606A325
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 161B5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Dcqc7B9M
X-Envelope-To: linux-sound@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zZzAGB6PGKd4FELjSv0HDFQG3xUi2sZMRP+1oFib+cg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797071014; v=1; x=1797675814;
 b=Dcqc7B9M0nl7WhCPCy8FLzbmOwz/vRAioUbDNfrFCTKcUMks0o87i8OnDE1WYR7zwvGJD2KX
 JaRKeGoqycMWWpVEyjnynGjr+s+AVl0wxlsBa6ej2dEJPs8HbabFpRIY06DnrX5b9I3s/bx4a2x
 Ftg5BM29fPZsvO0YJ2DGN0vo=
X-Envelope-To: linux-sound@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8bf3dc3f77b7150a;
	Sat, 12 Dec 2026 10:23:34 +0000
X-Mizu-Trace-ID: 8bf3dc3f77b7150a
X-Migadu-Flow: FLOW_OUT
Message-ID: <0b17a591-eaf5-4cd4-8773-ac50ec0c7191@linux.dev>
Date: Sat, 12 Dec 2026 11:06:44 +0100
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
Subject: Re: [PATCH v4] ALSA: hda/intel-dsp-config: Override Apollo Lake PCI
 class on Gauteng W3S
To: Steven 'Steve' Kendall <skend@chromium.org>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
 Liam Girdwood <lgirdwood@gmail.com>,
 Peter Ujfalusi <peter.ujfalusi@linux.intel.com>,
 Bard Liao <yung-chuan.liao@linux.intel.com>,
 Daniel Baluta <daniel.baluta@nxp.com>,
 Kai Vehmanen <kai.vehmanen@linux.intel.com>,
 Vijendar Mukunda <Vijendar.Mukunda@amd.com>, Mark Brown <broonie@kernel.org>
Cc: linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org,
 sound-open-firmware@alsa-project.org, linux-pci@vger.kernel.org
References: <20261211-gauteng-audio-class-set-v4-1-78a9689150c4@chromium.org>
Content-Language: en-US
From: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
In-Reply-To: <20261211-gauteng-audio-class-set-v4-1-78a9689150c4@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 22:11, Steven 'Steve' Kendall wrote:
> Gauteng Education Dept MODEL-W3S laptops advertise PCI class 0x040300
> (HD Audio, no DSP) on the Intel Apollo Lake audio controller
> ([8086:5a98]) even though the board uses an I2S ES8336 codec with no
> analog HDA codec and the firmware otherwise sets up the DSP.
> Consequently both snd_intel_dsp_driver_probe() and SOF's
> hda_dsp_probe_early() reject the device for DSP use and fall back to
> the legacy HDA driver.
> 
> Look up config_table[] before checking pci->class in
> snd_intel_dsp_driver_probe() and bypass the PCI class check when an
> entry matches via dmi_table, then add a Gauteng W3S Apollo Lake
> ES8336 DMI entry selecting SOF. In SOF's hda_dsp_probe_early(), only
> abort on PCI class 0x040300 when HDA_DSP_BAR (BAR 4) is absent.
> This fixes internal speaker and headphone audio output but not jack
> detection.
> 
> This patch and its initial changelog were generated by Google
> Gemini during an interactive debugging session given
> dmesg, lspci, DMI, and ACPI DSDT dumps from Gauteng W3S and MODEL-W3S
> laptops to diagnose why SOF failed to bind. This change was tested
> on physical MODEL-W3S hardware.

This device breaks one fundamental rule based on the PCI class, added
some 7 years ago, and changing the rules adds a risk of breaking some
devices, as shown by the Sashiko results.

If this is a one-off model, would there be any merit in using the
dsp_driver kernel parameter to fix the detection problem?

Alternatively, if this is indeed a Chromebook, can't the bad PCI class
information be fixed in CoreBoot?

In addition, what's the deal with jack detection? This can't possibly be
related to the SOF driver selection, are you saying there are more
problems on the codec driver side? Wouldn't be a big surprise, I tried
to help with this codec but gave up.

