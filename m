Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635454;
	b=wKBOWhLmsMexWzbf6wp24sMiIXISsaVZByh363NuSBVNTl6o7mA/w/D++7ga7JSqrBna
	 SBR0+ZYxfxN8xdGYyfpt+rprD1LY3Fz1eAcCHhg/k5TIAwuLWzyELrwPs/ny04FJ/tHwY
	 Cold1ftXyUB+R5GxMa06GVKBPy3cIgfczBE5HID4kfwhDAVJQhy3QP3adNXyJLn51A269
	 pFF2DGM1bx7vqzMtDnkpAnnrnwEfep5MCsRdQ7RWevzqvB2ThA2HglXlCFRw41Zw3VoBe
	 QWy9qfve1dCf4WA7riyT2/TNnXlUtoqqaxqUzEMNVJB6fkVm0Y+OE1qEWxBuDzb9UaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635454;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=fusPNK10+Efoe1ghfuJYAlYKsurgl/oJFeE9cXf7puU=;
	b=KimxnnF4nSs73zVEQX2In3Epf3aKO0zEAij+x1aQEFXhwWg1IUUnfUh81xtJTW54hWp2
	 rCuk3oQarn8Bd89vT46hrQuP1o67BGbijiGA0b5A+F9HdBbfL3N/cvCJjxeH9E54sxQ2+
	 7qTY+C7djR4oSXLnUSWAzYpRnwlTttEmkWQasy0ZPO66caumwZ06W76EnS+VvnHK99VB8
	 k8DS+pCUYTqKj1pBHQfoCSnuf/q3QBQwmTEU6vRMJ3hK64/AamGKX77ogU9BhWIBV53jl
	 XofwIM4EsygHyp3BC33pIJ6xKbmQsqrts7gNw3MK9FMbhYK/ympH9I8Bgh2CSj6F/hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=otcqwerd;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=octJIuWb;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=U3RcP1B+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=cvcfsgyh;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3CC606A330
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 09:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C3CC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=otcqwerd;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=octJIuWb;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=U3RcP1B+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=cvcfsgyh
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 94E5E76E15;
	Mon,  7 Dec 2026 09:14:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796634884; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fusPNK10+Efoe1ghfuJYAlYKsurgl/oJFeE9cXf7puU=;
	b=otcqwerdxO6WpvVOCxkZH1Db/D5Sio5EZKntO/gURzaXidpPOye5iMDVOaBSz0Ig1abkZ9
	0izYRGBd99wUtJP54/Sg17yhlOBp3buLEFVoaJpo6hEUfxqFMlEuKkoBoObYePWslSuRAx
	j1+wU+/3yOf8QosrhD7OwxSpkiNHPMc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796634884;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fusPNK10+Efoe1ghfuJYAlYKsurgl/oJFeE9cXf7puU=;
	b=octJIuWb1SGx7WdQsZ0R+d26eFOSSOQzJI78GFjvTCM+rJ7AdC2U/HZKgEbbKp+lmVJObq
	GtR6U7Ou3bw5PlBA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=U3RcP1B+;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=cvcfsgyh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796634883; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fusPNK10+Efoe1ghfuJYAlYKsurgl/oJFeE9cXf7puU=;
	b=U3RcP1B+ubnssHZJNHu7xCjd96kkAE8e6l1kDu3ZwRdSVpEnDoZniouMPfVbC/TU/Vrmog
	slYZ810zySZO+8OeDboBBYxIvkl6DmTOXmHNrV5cB3tZGr9b/SooRYJHhKt1c2OdL372oW
	IWEVcLNNixY3E6nuPKduJUl3QfXdALY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796634883;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fusPNK10+Efoe1ghfuJYAlYKsurgl/oJFeE9cXf7puU=;
	b=cvcfsgyha8MGMSLk5LdJGkNQtg0LaGY0c4x/d2nzeScSygUBdnw5wUC0SvuF+oaT2aHNKm
	Qxvm3KqvXyqEBSBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 55CA51352B;
	Mon,  7 Dec 2026 09:14:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 2dQaDAN5FmvKIgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 09:14:43 +0000
Date: Mon, 07 Dec 2026 10:14:42 +0100
Message-ID: <87qzftqwot.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Zhang Heng <zhangheng@kylinos.cn>
Cc: tiwai@suse.com,
	matus@malych.org,
	sboglione@gmail.com,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: hda/realtek: Fix mute LEDs on HP 255 G10 Notebook PC
In-Reply-To: <20261207073444.127420-1-zhangheng@kylinos.cn>
References: <20261207073444.127420-1-zhangheng@kylinos.cn>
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
X-Spamd-Result: default: False [-13.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	DWL_DNSWL_LOW(-1.00)[suse.de:dkim];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[suse.com,malych.org,gmail.com,vger.kernel.org];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,kylinos.cn:email]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -13.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 94E5E76E15

On Mon, 07 Dec 2026 08:34:44 +0100,
Zhang Heng wrote:
> 
> The HP 255 15.6 G10 (ALC236, subsystem 103c:8b2f) needs the
> ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO quirk for its mute LEDs, like
> the 15-fc0xxx (8dc9).
> 
> Link: https://bugzilla.kernel.org/show_bug.cgi?id=222044
> Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>

Applied now.  Thanks.


Takashi
