Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120664;
	b=1mPngf1+pAxcufN4KIR1Rs7+1M8M3m0QAxnfY0LlueWa8RmG7q5Ms2RKC7HSFvFAwvzy
	 YSoJZUwbBXILjuna8YoiGpPiooJEwfoh23GgXBp8kqLJNRmrZtP9rkzKru75tPEaS7ycx
	 11oCp6Y51RYINBuxuyokWgZETR3pHRfdai/al/QKCvU/uObJLZWThvc4alpmMmmEtpYMr
	 gYEKIvbeokQmyc0zHv9G/Xj73JzN7zskTyJXXDxCTuKc2EgZtTPytH/+lEFXkSYBHvIsj
	 zxnE9/wVZmsUJ11/utwH+W9Ry83jE6CNWwyNw9sFYaDh2WStkiKQ5Ws7ihUeNnxncMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120664;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Level:X-Spam-Flag;
	bh=8ROaWK7mTaBgfhWeM5FrtFlHa+KhbkDdJAVnEXJ92KY=;
	b=ZQNpDaKlYGXdS1SydtT0cmZwaqG6hjrp6GLpsJDc2BWru8UVTUqHct8XyD5VVjAUYF2o
	 rIJlzvI/wSQth0ZJ3LrHJKmUlKui6QTElk4j8UKfkHrG751j+gh6S9fPJJXkYze97R7Pd
	 zyHpfJpfvLghik6tozHRiD3gktrdtcL/B7hEbRufaR/pQfIUcgV1rWTwEQTKk5nEwxv8R
	 lOFKtqp5yd5CRT7Z7EUpiUZHz9tF2VOOTzTUd8xz2ChbwWWZKRft9yErXvwMDMZp5UqCx
	 t7Os3FUfksNYzEX+lWJU4K7cE9gmYUYgQp+WtdzoQe3324kX9oqPGdote6qZvrWWMdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UA6msm+Z;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="vA23+/gG";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UA6msm+Z;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="vA23+/gG";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5D5606A32D;
	Tue,  1 Dec 2026 10:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E5D5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UA6msm+Z;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vA23+/gG;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=UA6msm+Z;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=vA23+/gG
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 626D322304;
	Tue,  1 Dec 2026 10:24:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796120662; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8ROaWK7mTaBgfhWeM5FrtFlHa+KhbkDdJAVnEXJ92KY=;
	b=UA6msm+ZCqMExn27SI/YAjzN+5tSPEEpms6E58UvpKwq99fuC6LGT/PrM7CXw6zKT2o/VF
	3kZ+YsBJ2Ff0WLv6VrbPnWWnlCAmtP2AXZxXV8X7i3AAXtoznNS7bOLHG0GyS6FHslw0xi
	gZg4Tm4KfQa9U4qFhZKSIpcQK4ce8Rc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796120662;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8ROaWK7mTaBgfhWeM5FrtFlHa+KhbkDdJAVnEXJ92KY=;
	b=vA23+/gGQNWQP51H/ReUKospNyC/PbBOvQLOA/2ADlYTR1jRWji4NH8wIiEoGKmIzj39GT
	qc/g5ybSV7X8zzBw==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796120662; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8ROaWK7mTaBgfhWeM5FrtFlHa+KhbkDdJAVnEXJ92KY=;
	b=UA6msm+ZCqMExn27SI/YAjzN+5tSPEEpms6E58UvpKwq99fuC6LGT/PrM7CXw6zKT2o/VF
	3kZ+YsBJ2Ff0WLv6VrbPnWWnlCAmtP2AXZxXV8X7i3AAXtoznNS7bOLHG0GyS6FHslw0xi
	gZg4Tm4KfQa9U4qFhZKSIpcQK4ce8Rc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796120662;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=8ROaWK7mTaBgfhWeM5FrtFlHa+KhbkDdJAVnEXJ92KY=;
	b=vA23+/gGQNWQP51H/ReUKospNyC/PbBOvQLOA/2ADlYTR1jRWji4NH8wIiEoGKmIzj39GT
	qc/g5ybSV7X8zzBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1F14D134E9;
	Tue,  1 Dec 2026 10:24:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id wybCOlWgDmtjSgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 01 Dec 2026 10:24:22 +0000
Date: Tue, 01 Dec 2026 11:24:21 +0100
Message-ID: <87mrqpz4bu.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Flavio Giacchetti <flv.giacchetti@gmail.com>
Cc: michal.pecio@gmail.com,
	linux-usb@vger.kernel.org,
	linux-sound@vger.kernel.org,
	regressions@lists.linux.dev,
	regressions@leemhuis.info,
	oneukum@suse.com,
	tiwai@suse.com,
	perex@perex.cz
Subject: Re: [REGRESSION] Creative Sound Blaster X3 (041e:3264) fails USB audio probe on Fedora 7.3.4
In-Reply-To: <CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
References: <CACKiatc1Bj2et4kcXDJiYx28XXxoo6iHPc9nYt3GhTCxUmdnsA@mail.gmail.com>
	<20261125203211.76029bf0.michal.pecio@gmail.com>
	<CACKiateKEggvx60zugZt_C1ejcLv55OiL6Hyv=DkF72370FU1Q@mail.gmail.com>
	<20261128064331.7324a947.michal.pecio@gmail.com>
	<CACKiatfenfh_7hOHjuAaY0DptHG2JMjQ0r8Zo6E0bfawFpXXxw@mail.gmail.com>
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
X-Spamd-Result: default: False [-10.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCPT_COUNT_SEVEN(0.00)[9];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com,vger.kernel.org,lists.linux.dev,leemhuis.info,suse.com,perex.cz];
	FREEMAIL_TO(0.00)[gmail.com];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -10.80
X-Spam-Level: 
X-Spam-Flag: NO

On Sat, 28 Nov 2026 13:37:17 +0100,
Flavio Giacchetti wrote:
> 
> Hi Michal,
> 
> I checked the historical kernel logs for both questions. The same X3
> (041e:3264, bcdDevice 10.90) came up at 480 Mb/s with cdc_acm bound to
> interface 1 on these Fedora kernels:
> 
>   7.2.15-200.fc44: 4 boots
>   7.3.3-200.fc44: 10 boots
>   7.3.3-300.fc45: 6 boots
> 
> I found no disconnect or re-enumeration of the X3 in those boot logs,
> and no sample-rate or mixer timeouts of the kind seen on 7.3.4. There
> was one later 7.3.3-300.fc45 boot at 12 Mb/s, which I excluded from the
> high-speed comparison. I have not yet reproduced the failure on an
> upstream build or identified the first bad commit.
> 
> In the meantime, would you and the ALSA maintainers consider a quirk in
> snd-usb-audio limited to 041e:3264? The setting I have been using is:
> 
>   options snd_usb_audio
> quirk_flags=041e:3264:skip_clock_selector|skip_iface_setup;

If that improves the situation, then why not.
Could you work on a patch and submit for upstreaming?


Takashi
