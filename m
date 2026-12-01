Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111698;
	b=NsDIl7AK8RiMGFLFiVuKO30HqfpLLMdgifsDADELIdSgZtiVohmqejZmqww/Poc2oXBf
	 a3KTcfaTMrZ8u9TbEcWgXASZgQtaMcOpQ9pXh5Z9J4PEaqpdlzSXXqD2Y5HL9GSbZBFQQ
	 GGRuW+q80NmLTqFvBhlukkpA4IkufERWKum2cCysX059uKR8ccx55VH93sLq3Hipw21qM
	 bdITlHTHNwtrK5O+XhP4iHfIubgTUZgP+uCH9aV3dmquqBsKdrSa9q/SAi7fnRZZvLdZE
	 YeYXz3JKRd2RN5mAnDrEUfnVqAn2Hbrg/N6jEMHHI3hXCh6eNK0sbw+yhcCeVexRM0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111698;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=dx4sopdgfyVO1lVwa++ou1tbesWaZn43wbYAwD1Ring=;
	b=xrM43D4DyQh1yEf4xocP1DldLOgKJU9j6kRtThsUQknOXeW4z41jl8dPufjHqLxYhfRP
	 bHCPJ3Me/o3EyvsKJA8CEMp4XQr1O+KM4zHStNB8Ng/ALtBk/2Z6FRiPxDZ7CaAGhYxtu
	 vcil5no855ctiX63nlNt7GyEsVjig8XPeJJp4+Y3lR1C04Nsr5gUu/kgxVjCa77Ssb0rJ
	 7Ai0UvFUpj7R+DWHTShKBJxBfu3yT6mOeKmuMeZg2bcST7cKbhGQZSWEWU90bnx3LOvRg
	 H+s2frBiirZ09UzpPxIud2H4vMUisl9IwrVduJnEMyWH4H2NI3Cez1oRCe4L81wszkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JFwRR8TH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=e5NY0+Rh;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JFwRR8TH;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=e5NY0+Rh;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324A6606A31A
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 07:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 324A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JFwRR8TH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=e5NY0+Rh;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=JFwRR8TH;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=e5NY0+Rh
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id AFFC01F78A;
	Tue,  1 Dec 2026 07:54:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111696; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dx4sopdgfyVO1lVwa++ou1tbesWaZn43wbYAwD1Ring=;
	b=JFwRR8THveUIstxzxWtl7dRl0e+aI8sGThuIjEg8fXSWDb0c0hKMEtgkislyKbQbe41xw2
	oMXQsTNHcwea5oHdUOW7T7HQyeXHj870mNa6um3At5usyLj1ZrITlf2TneV6MU/RLk5hBp
	SJoUvhE+3DaiEkn2SKvAeZ2jyuGc/mU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111696;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dx4sopdgfyVO1lVwa++ou1tbesWaZn43wbYAwD1Ring=;
	b=e5NY0+RhRy9Q6SHuOQHBi/4tOEM2i81x9Dkk/s0+/lQQhcORB5LHx9YjWQvnCfGCm3OSR0
	ikRwhPbFDxbGd1DQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796111696; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dx4sopdgfyVO1lVwa++ou1tbesWaZn43wbYAwD1Ring=;
	b=JFwRR8THveUIstxzxWtl7dRl0e+aI8sGThuIjEg8fXSWDb0c0hKMEtgkislyKbQbe41xw2
	oMXQsTNHcwea5oHdUOW7T7HQyeXHj870mNa6um3At5usyLj1ZrITlf2TneV6MU/RLk5hBp
	SJoUvhE+3DaiEkn2SKvAeZ2jyuGc/mU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796111696;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=dx4sopdgfyVO1lVwa++ou1tbesWaZn43wbYAwD1Ring=;
	b=e5NY0+RhRy9Q6SHuOQHBi/4tOEM2i81x9Dkk/s0+/lQQhcORB5LHx9YjWQvnCfGCm3OSR0
	ikRwhPbFDxbGd1DQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 711C2134E9;
	Tue,  1 Dec 2026 07:54:56 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id wZE9ElB9Dmt8MAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 07:54:56 +0000
Date: Tue, 01 Dec 2026 08:54:55 +0100
Message-ID: <875wxd1lm8.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Alexander Selishchev <alexanderselishchev@gmail.com>
Cc: alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: hda/realtek: Add mute LED quirk for HP Pavilion 14-dv0xxx
In-Reply-To: <20261128215544.7127-1-alexanderselishchev@gmail.com>
References: <20261128215544.7127-1-alexanderselishchev@gmail.com>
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
Content-Type: text/plain; charset=US-ASCII
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Sat, 28 Nov 2026 22:55:44 +0100,
Alexander Selishchev wrote:
> 
> Add a SND_PCI_QUIRK entry for HP Pavilion 14-dv0xxx (PCI SSID 103c:87c9) with ALC287_FIXUP_HP_GPIO_LED to enable the mute LED.
> 
> Signed-off-by: Alexander Selishchev <alexanderselishchev@gmail.com>

Applied now.  Thanks.


Takashi
