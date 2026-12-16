Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452422;
	b=OtObM7XQNvvs8+l0sju3mKQPIR0QtAiSWzDPhQr7AnT9AUTvlvZOPbA9+YlW/uJdI8iv
	 sd6Ak2l7BalxZiTNn/G3U2v8QpQSYpC1jgfwpaQvGY4dAAyEsG0KUBMChYi+gkm6ySoCh
	 fuTP67TanaItWGlo/rDyYYy19yKx37d88g93jIIlN3t4EKPz953lsrnxDcNAOZzwupWLt
	 rlwSJaHAa2A9rRsR3Dk9YHJ+QLMV7CKqiXRsoqMYidVdWRZBcCaHFOiOtohyUWk3F9Ok0
	 +mpxq0Y1ssxlM83PS3v2bpoLtU5JPeTJm2Mu3DTk7Xx5R6fJ5USGH8KdnZDOwmI0vfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452422;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Spam-Level;
	bh=Qn7hDblHfsC3AHQhlLXaLn041aAergM6kKZCAbAGfV8=;
	b=YDNzYpuMQBjPxfKs5UtfHqcIXPpCQewlhQaF8olUFMq/71Xt4oGjsbs4FnnGGkDMfadg
	 9Y3LBF1hL5jzM25dsIbLxWomRDszgLsgjSaRLXGjcPg6QvIG/wMA52JXYNB7rrlp3fbFW
	 +LD/eN5LOnIGd/miCxudDLvJy/Pl9HvSmvNrsQmd3SthHHcuUL7pVDqoQI9jHmf0Xv83i
	 ZidnEjp+1wKxsxZz+S7VTEidjrSfXYcuc3jXZfO14YCoCD8qSA/G1JHrGZX6V8IdJ/X1m
	 lhXbnZENJ6yOksQMlnv4AesQ8SrNb8aQT3NGuas8fixoHsCqXzixWaNPDwnYSbBAbaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PoJ6j0UA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=foXGDDuS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PoJ6j0UA;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=foXGDDuS;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BBD606A684
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 20:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55BBD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PoJ6j0UA;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=foXGDDuS;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=PoJ6j0UA;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=foXGDDuS
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id C1B601F8B0;
	Wed, 16 Dec 2026 20:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797452409; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Qn7hDblHfsC3AHQhlLXaLn041aAergM6kKZCAbAGfV8=;
	b=PoJ6j0UANLBR+fEGy2ELmwndJpQqa8yVC9ZkNLevGgxlbSLrjxMJS+JE09VuCx7Nk7Lxtx
	ICvl2CPgh53BRAU/V0STh5szW8Bx7Ot2jRe0VFaHoAJIPVxBObcqpdQ1pqaTHifyjN9rN4
	TH6mZQCR4pgk4QjIBRctkW077ENgcks=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797452409;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Qn7hDblHfsC3AHQhlLXaLn041aAergM6kKZCAbAGfV8=;
	b=foXGDDuS6OmEZ+XcqNTuqMBaiOv6JzHFbZlcxl+3Anwp4cDzF0NPfiVAsaTrEqYeCCwJCj
	eF7oLp9z8O7ZF3BQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797452409; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Qn7hDblHfsC3AHQhlLXaLn041aAergM6kKZCAbAGfV8=;
	b=PoJ6j0UANLBR+fEGy2ELmwndJpQqa8yVC9ZkNLevGgxlbSLrjxMJS+JE09VuCx7Nk7Lxtx
	ICvl2CPgh53BRAU/V0STh5szW8Bx7Ot2jRe0VFaHoAJIPVxBObcqpdQ1pqaTHifyjN9rN4
	TH6mZQCR4pgk4QjIBRctkW077ENgcks=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797452409;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Qn7hDblHfsC3AHQhlLXaLn041aAergM6kKZCAbAGfV8=;
	b=foXGDDuS6OmEZ+XcqNTuqMBaiOv6JzHFbZlcxl+3Anwp4cDzF0NPfiVAsaTrEqYeCCwJCj
	eF7oLp9z8O7ZF3BQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 97F7913408;
	Wed, 16 Dec 2026 20:20:09 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id BZ8uIXnyImtjBAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 16 Dec 2026 20:20:09 +0000
Date: Wed, 16 Dec 2026 21:20:09 +0100
Message-ID: <87y09pyo3q.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Mark Brown <broonie@kernel.org>
Cc: Takashi Iwai <tiwai@suse.de>,
	linux-sound@vger.kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>
Subject: Re: [GIT PULL] ASoC: Updates for v7.5
In-Reply-To: <179744381404.2106501.9288821891248793728.b4-pr@b4>
References: <179744381404.2106501.9288821891248793728.b4-pr@b4>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=ISO-8859-2
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -12.30
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_CC(0.00)[suse.de,vger.kernel.org,gmail.com];
	RCPT_COUNT_THREE(0.00)[4];
	TO_DN_SOME(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Level: 

On Wed, 16 Dec 2026 18:56:54 +0100,
Mark Brown wrote:
> 
> The following changes since commit 3bb8ef7119298ae3e24cc787d719dd79b60546e1:
> 
>   ASoC: tas2781: Fix wrong config count used in fw header parsing (2026-12-09 17:31:47 +0000)
> 
> are available in the Git repository at:
> 
>   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git tags/asoc-v7.5
> 
> for you to fetch changes up to 299b7f66df2c5599dd34a4b7083906f5a5178a04:
> 
>   ASoC: rt721-sdca: Disable HP impedance sense on shutdown to fix pop (2026-12-16 14:03:48 +0000)
> 
> ----------------------------------------------------------------
> ASoC: Updates for v7.5
> 
> This is an enormous update, while a lot of that (certainly by patch
> count) is due to random cleanups people are doing of mostly minor issues
> that are unlikely to show up in practice we also have a huge set of new
> drivers here, plus Morimoto-san continues to chip away at the core
> refactorings with some help this time from Amadeusz.
> 
>  - Move remaining CODECs over to the standard set_jack() callback from
>    Amadeusz S³awiñski.
>  - More refactoring of APIs for clarity and componentisation from
>    Morimoto-san.
>  - Improved test coverage for Cirrus devices.
>  - Consolodiation of Tegra machine driver code.
>  - Many, many cleanups of fairly minor correctness issues.
>  - Platform support for many x86 systems.
>  - Support for AMD ACP7.B/F SoundWire, Amlogic GXBB and S4, Airoha AN7581,
>    Awinic AW8155 and AW88461, Cadence I2S-SC/MC, Everest ES8316 and
>    ES7202, Fortemedia FM34NE, Ingenic X1600, Iron Device MA5311,
>    Mediatek MT8901, Nuvoton NAU83G10, NXP TFA9865, Qualcomm Glymur, Hawi,
>    Mali, Shikra, SM8350 and SM8650, Texas Instruments PCM1975 and
>    TAS2557, and Xilinx AXI4.

Pulled now.  Thanks.


Takashi
