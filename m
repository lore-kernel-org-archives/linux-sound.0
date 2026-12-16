Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=85.128.243.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448602;
	b=fnbrsi2qVZJv4dJ9FP1OUj5VOeGABfQp26N9MsYiy4E4e6EeFQT0mgE4HNZVEKU8bLLA
	 FBgUMx+C/W9ROBRHwZXiWGYYFw9ZsI07IWE/dcIaO++OBS3YYC+3xDdtEAxng2QZhXqey
	 lYpILwfI5nhBXDIidbqy91ees2QauLhs6c/oOZI9Mx/IgocroxlPu5FyML5WmvJZ+6h5S
	 +LW60pCjoWwFFiIgpyS2mHVb31QLlNSAtsGnlDvKyksxGFMBHALb6WfVjYdxyKpEvzpVf
	 E6A3tgszFu6taxj6gV6haZddht3+VT5Yu9pIf8hfYU0wjHt/qOmU8GFwa8cgFZY8hsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448602;
	h=DMARC-Filter:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=p3OQkv0gM1qRg5ZeIsq0PtHm0noMFwiAG1sMqES7waM=;
	b=gHfasiVY/dnHgU12oKMScstx7gf8RGQtk48ODDkEGit2AZsHFNG+BNY/D3X5XD3iBcX3
	 QKz/hB1eR/huyYzd9LnWMj1KZj3W015b8p4AwnNAzAD7i5zIuJ7sHxTq0Urjlki19sT8Q
	 n4AKb3YYfOSyox/cOTCSC7q9zxvPvOZk8+bTMoMGZ6XMMLWmTYWhJOKB+GLpAw/fm0PtR
	 aBXxMHrvj4OLGVh/WCWY1QrdR9gu+/3z+R5CSzT4h94Hy2UG2F+Cu3h42zJdBLXN6kuoV
	 DeEPrGdVDi6O9ZQlGs7s045Gze2U4BL1K3hyBObGF+NZM1Zh5AG61JHk1FsqFVZKcTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=asmblr.net;
	spf=pass smtp.mailfrom=asmblr.net;
	dkim=pass header.d=asmblr.net header.i=@asmblr.net header.a=rsa-sha256 header.s=1706450368.internal header.b=vVd3AJ49;
	arc=none smtp.remote-ip=85.128.243.59
Received: from shared-aoh59.rev.nazwa.pl (shared-aoh59.rev.nazwa.pl [85.128.243.59])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1995606A31D;
	Wed, 16 Dec 2026 19:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1995606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=asmblr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=asmblr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=asmblr.net header.i=@asmblr.net header.a=rsa-sha256 header.s=1706450368.internal header.b=vVd3AJ49
X-Virus-Scanned: by amavisd-new using ClamAV (5)
X-Spam-Flag: NO
X-Spam-Score: 2.975
X-Spam-Level: **
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=asmblr.net;
	s=1706450368.internal; t=1797448592;
	bh=p3OQkv0gM1qRg5ZeIsq0PtHm0noMFwiAG1sMqES7waM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=vVd3AJ497KfW9mkWGBWWtEryb+HRSo7eITprcaOvOhy6xaR14MkbveIZzRwU4lxv+
	 aAwDzpdxY5ZvHkk9gptbW2zjAKNg5zsddn0TcbYezDeWynNOHWvv9E086hxWYPH4f9
	 S8nyFD/SXK5my2OFiXRjhiKMCehenbnrqjhSZat+qIro4p/h2JEy2MIz89vR8lxSTS
	 uGhPWC40aq011++DL1lDEKr99BwxXGllzASJGtLS0yIEKOf5kZKt/J7YHmE6+P81P7
	 0H94UA86E1gFqDUaKUsy3OTSf+Y1RUqnQWQyNcy1hK1pqr/ZUszENlIa+r5KWjhRNE
	 A6Etzh84224kQ==
Received: from milkyway (91-150-221-120.dynamic.play.pl [91.150.221.120])
	by server753313.nazwa.pl (Postfix) with ESMTP id E17B51BE845;
	Wed, 16 Dec 2026 20:16:31 +0100 (CET)
Date: Wed, 16 Dec 2026 20:16:31 +0100
From: Amadeusz =?UTF-8?B?U8WCYXdpxYRza2k=?= <amade@asmblr.net>
To: Tim Helgeson <timrs2998@gmail.com>
Cc: Cezary Rojewski <cezary.rojewski@intel.com>, Liam Girdwood
 <liam.r.girdwood@linux.intel.com>, Peter Ujfalusi
 <peter.ujfalusi@linux.intel.com>, Bard Liao
 <yung-chuan.liao@linux.intel.com>, Kai Vehmanen
 <kai.vehmanen@linux.intel.com>, Mark Brown <broonie@kernel.org>, Jaroslav
 Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Pierre-Louis
 Bossart <pierre-louis.bossart@linux.dev>, linux-sound@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ASoC: Intel: avs: Limit volume module lookup to the
 control's widget
Message-ID: <20261216201631.6a65332b@milkyway>
In-Reply-To: <94f943a5-3432-464d-8b22-d155a3998157@gmail.com>
References: <94f943a5-3432-464d-8b22-d155a3998157@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, 16 Dec 2026 10:33:06 -0600
Tim Helgeson <timrs2998@gmail.com> wrote:

> From: Tim Helgeson <timrs2998@gmail.com>
> 
> avs_get_volume_module() walks every active path of the device and
> returns the first peakvol or gain module whose ctl_id equals the id
> of the control. The ids come from the topology, default to 0 and are
> meaningful only within one path template, see
> avs_get_module_control(). The paths of all cards are on
> adev->path_list, so a volume or mute control of one card reads and
> writes a module of another card.
> 
> On a Google Pixelbook Go (max98373 speakers, DMIC) each topology has
> one volume control and neither sets an id [1][2], so both are 0. With
> only capture running:
> 
>   amixer -c DMIC cset name='DMIC Volume' 100%
>   arecord -D hw:DMIC,0 -f S16_LE -c 2 -r 48000 rec.wav &
>   amixer -c MAX98373 cget name='DSP Volume'   # 2147483647, max 1073741823
>   amixer -c MAX98373 cset name='DSP Volume' 0 # recording goes silent
>   amixer -c DMIC cget name='DMIC Volume'      # 0
> 
> With both streams running, both controls act on the module of the
> stream that was started first: 'DSP Volume' changes the microphone
> gain, or 'DMIC Volume' changes the speaker gain and can set it to
> twice its maximum.
> 
> Search only the path created from the template of the widget the
> control belongs to.
> 
> Found, fixed and described with the help of an AI coding assistant
> (Claude Code).
> 
> Fixes: ff04437f6dcd ("ASoC: Intel: avs: Fix module lookup")
> Link: https://github.com/thesofproject/avs-topology-xml/blob/221e4a6e652e15c54b21ae018c32ae0ab3e4eab1/i2s/max98373-tplg.xml#L120 [1]
> Link: https://github.com/thesofproject/avs-topology-xml/blob/221e4a6e652e15c54b21ae018c32ae0ab3e4eab1/dmic/dmic-tplg.xml#L571 [2]
> Signed-off-by: Tim Helgeson <timrs2998@gmail.com>
> ---

Makes sense to me, good catch!

Reviewed-by: Amadeusz Sławiński <amade@asmblr.net>
