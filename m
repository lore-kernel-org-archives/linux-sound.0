Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116417;
	b=xuQ4pVScXbJWJrSoGOkgAsRsTl0Tjtu6uhtwSQsUjwhLUzvxiJuS6iowb1Z2Msq3BK4z
	 1XmW2WoFkBxS4oMOwW2gwe+gL36gjmzMEg8x+jSCveVASsV5Cf2bK4UMYLKKbs0I/3pkR
	 MQmV0kQ+S5S1xA44Ikt4JbQ3MaSKgDGm+HJO1isMXI+NR7v0xf00ra92jgrK3Y+6dJRb1
	 yw11nNSetV1oWpZI/BQCR9HUxcYR5ZJ+RmAM2GCr7sdhsUwsc0Adwp8fHbWObN0N6SQrv
	 8Ct+4pBhqgcd67BQUrLDceotQrlpTo+BChNAfiCF4j1GxQOwZ1ck3CA2tIO93Gr+47g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116417;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=O29NkTY/3jA3eA/6Z0NqB0I2e0OwU3C+q5lHQ16dPwk=;
	b=ro8UCbltDv1NqKcG3Tqyd8f+hFmShUGGxnmhXYJrhfYIhHhsyVSg85QdRuvLbVlIjwlv
	 a50oO3tCdAMHmleQYwrXMEnOTUv3iaN99fj9eh+mFLcSrtLzUzU6/52nyBkHyFLcfaHJ+
	 Mg7uHgqiXxwWCm1THP2P8yg9QLLES5Q+gYc481F3qBsVpH8P+ZXxeAA306E9q528dPsHP
	 oxFDL0HvpN24pL6xsYhVb6138MSMRPxSIOo1YDt23steYGScFh7iGCK1gPcCFV4TY9k8g
	 xMDI8ihDq+ZE0wuALZeb+HIwxjSxpZmzJDNVbPyb2oaHsjuN1o/9kOLanpAOnmWgmIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ij1l70Pq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wQ6si1Uj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ij1l70Pq;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wQ6si1Uj;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70295606A327
	for <linux-sound@vger.kernel.org>; Tue,  1 Dec 2026 09:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70295606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ij1l70Pq;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wQ6si1Uj;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ij1l70Pq;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=wQ6si1Uj
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 74BE0223B2;
	Tue,  1 Dec 2026 09:13:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796116414; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=O29NkTY/3jA3eA/6Z0NqB0I2e0OwU3C+q5lHQ16dPwk=;
	b=ij1l70PqozftJRd6+KDzl/CiTRddvzwq56TWTlWqYtVWJKZguvzgawFf+PCWyNWIUYVIdp
	ZYw98yo3zqBXiE+41ApVJcgZRBdp0mk9QdlfWvsLT6qvucDMVAnTcN95114UuUTd0l2uex
	1WA3TJWrd8+CH6oGmtwciiJYRkTiaN0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796116414;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=O29NkTY/3jA3eA/6Z0NqB0I2e0OwU3C+q5lHQ16dPwk=;
	b=wQ6si1UjC1FrGxPIyX/chHbYASgNJ/aGk48fxj5Yv4yuY69//t/6zVlB5vUDzHnnG1UmxB
	KLfH9457AzIn9HDw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796116414; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=O29NkTY/3jA3eA/6Z0NqB0I2e0OwU3C+q5lHQ16dPwk=;
	b=ij1l70PqozftJRd6+KDzl/CiTRddvzwq56TWTlWqYtVWJKZguvzgawFf+PCWyNWIUYVIdp
	ZYw98yo3zqBXiE+41ApVJcgZRBdp0mk9QdlfWvsLT6qvucDMVAnTcN95114UuUTd0l2uex
	1WA3TJWrd8+CH6oGmtwciiJYRkTiaN0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796116414;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=O29NkTY/3jA3eA/6Z0NqB0I2e0OwU3C+q5lHQ16dPwk=;
	b=wQ6si1UjC1FrGxPIyX/chHbYASgNJ/aGk48fxj5Yv4yuY69//t/6zVlB5vUDzHnnG1UmxB
	KLfH9457AzIn9HDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2FBC9133F6;
	Tue,  1 Dec 2026 09:13:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id iklfAr6PDmv0fwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 09:13:34 +0000
Date: Tue, 01 Dec 2026 10:13:33 +0100
Message-ID: <87tskxz7lu.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: ferringb@gmail.com
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v2 0/2] ALSA: usb-audio: Mixer quirks for ASRock X870E Taichi
In-Reply-To: <20261119-alc4082-taichi-v2-0-03ad1352f807@gmail.com>
References: <20261119-alc4082-taichi-v2-0-03ad1352f807@gmail.com>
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
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email,msgid.link:url,imap1.dmz-prg2.suse.org:helo,perex.cz:email]
X-Spam-Score: -12.30
X-Spam-Level: 
X-Spam-Flag: NO

On Thu, 19 Nov 2026 17:08:17 +0100,
Brian Harring via B4 Relay wrote:
> 
> The ASRock X870E Taichi / Taichi Lite onboard audio (26ce:0a0b, Realtek
> ALC4082) has its headphone volume control misassigned to the rear
> output, resulting in the rear output being full volume and only
> mutable, and the headphones falling back to software control.
> 
> Patch 1 uses the existing ALC4080 map to correct the assignment. This is
> a fix: the headphones get their actual hardware control, and the rear
> output falls back to software.
> 
> Patch 2 adds a hardware volume control for the rear output through the
> ESS ES9219 DAC behind it.
> 
> Validation was against alsa-ucm-conf 1.2.16 and a 7.3.3 kernel. The
> resultant changes to the PipeWire sinks are below:
> 
> 7.3.3:
>   SPDIF       HARDWARE HW_MUTE_CTRL DECIBEL_VOLUME LATENCY
>   Speaker     HARDWARE HW_MUTE_CTRL HW_VOLUME_CTRL DECIBEL_VOLUME LATENCY
>   Headphones  HARDWARE DECIBEL_VOLUME LATENCY
> 
> with remap:
>   SPDIF       HARDWARE HW_MUTE_CTRL DECIBEL_VOLUME LATENCY
>   Speaker     HARDWARE HW_MUTE_CTRL DECIBEL_VOLUME LATENCY
>   Headphones  HARDWARE HW_MUTE_CTRL HW_VOLUME_CTRL DECIBEL_VOLUME LATENCY
> 
> with remap + ES9219:
>   SPDIF       HARDWARE HW_MUTE_CTRL DECIBEL_VOLUME LATENCY
>   Speaker     HARDWARE HW_MUTE_CTRL HW_VOLUME_CTRL DECIBEL_VOLUME LATENCY
>   Headphones  HARDWARE HW_MUTE_CTRL HW_VOLUME_CTRL DECIBEL_VOLUME LATENCY
> 
> ---
> Changes in v2:
> 
> The sashiko issues reported in [1] should be fully addressed, enumerated
> below.
> - patch 1: sashiko: correct the comment stating the wrong feature unit.
> - patch 2: sashiko: update the cache only upon success, and now do it per
>   channel.  Channels are now named left/right for clarity.
> - patch 2: use FIELD_* functions for the cache.
> - Link to v1: https://patch.msgid.link/20261108-alc4082-taichi-v1-0-942558088157@gmail.com
> 
> For the usage of FIELD_* functions, I realize that may seem like overkill-
> I did this for clarity, and since in probing the driver a bit further,
> there is some logic in there related to microphone boosts.  That probably
> has relevance to bugs like [2], despite that being ALC4080 specific.
> 
> [1] https://lore.kernel.org/linux-sound/sashiko-outbox-203925@kernel.org/
> [2] https://bugzilla.kernel.org/show_bug.cgi?id=218913
> 
> To: Jaroslav Kysela <perex@perex.cz>
> To: Takashi Iwai <tiwai@suse.com>
> Cc: linux-sound@vger.kernel.org
> Signed-off-by: Brian Harring <ferringb@gmail.com>
> 
> ---
> Brian Harring (2):
>       ALSA: usb-audio: Use ALC4080 mixer map for ASRock X870E Taichi
>       ALSA: usb-audio: Add ES9219 speaker volume for ASRock X870E Taichi

Applied both patches to for-next branch.  Thanks.


Takashi
