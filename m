Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496628;
	b=Ca+xDxaBcOtCmCV46Mctn+QBsstfx+Xr49tJ47AZlO3SOfLu1kjdAzcd7fa0cAs0VIo/
	 Yn9vXZ3RExmzSM5zkF3h445L0wH2zqRdgwW6TTDGCWlhol0sgH3OIVz0bA/94bYSLWsM1
	 TQdBV2OaHVeYuXD2QCaD34zieeBd3aP8AQ9JGBFaWTMbZ6GCCFDZ1/hCGCDyjOojOvDbp
	 4ibS4g/tzX56jxS5kPpgqoJjcbwcOOPdDN6B9Hp2SJws2HAOUWthTnQUQTCUcW6FQMxlF
	 2gk0jkkXgwhLfp6SrS9Y/1jQhkYxQ9BYfLptVYkSYi3wrgwyPNOI8xIOg/FzsY1gS9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496628;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=JPuryL6Ag0+J1N45RdpEUzT0QyliE79k9Qxv3WPumC4=;
	b=ltV5szntPSrwqpQlWTkkPc6WWvUiSgrgBl6PvLq5Qv7xbFWhu5n8zTCxxNu12z0vPeXf
	 S+Q3mqHozZYCvbOriL6ArfZ2OhpIOhjHH5pxU4rSVKNX8w+emzgWObp+/+hnk+vQJl4hg
	 E4u10ZiIFGEIMdKnbNp/0e0DrtWlKemdiUhIdvMIK/09Dufh5OIxTejzIyHohB+VU+WF2
	 aFuhlfx/hX47GxASf3DC3KPrJpLvPzIbhu6M3XSxNdo1wjtohLkDQ3i63kWZwEp5X+Dth
	 OOhicGGawGGQyiia4hQ3a5iKhuOnu9HW+UG/R0wGSRQqGdiAyQNpObN7dSX0BCQjvPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lF4YnGXL;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=yED0RdJI;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lF4YnGXL;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=yED0RdJI;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9F4C606A338;
	Thu, 17 Dec 2026 08:37:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9F4C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lF4YnGXL;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=yED0RdJI;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lF4YnGXL;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=yED0RdJI
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id D7BAF1F809;
	Thu, 17 Dec 2026 08:37:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797496625; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JPuryL6Ag0+J1N45RdpEUzT0QyliE79k9Qxv3WPumC4=;
	b=lF4YnGXLArUaEjAM3+6uBvd9fNmH1h4bER5s7d2AEZWM/P1YY3dG62tEyLw+QrbbGzjS6h
	M+0y31p9BiZBSJkRRZRdtW+joieWErq4K+OKolYHZhOnUdj6g4q/EtMtHzkqYWHaOz3LUH
	td6ASLUYaaETWqkdDkE5kN70p8qO8uc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797496625;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JPuryL6Ag0+J1N45RdpEUzT0QyliE79k9Qxv3WPumC4=;
	b=yED0RdJItdMaF/I5L48Nexd1RRIrmGHIAprxDkDn2Kxh59VOaZ3ClP6ntG4R0zPeH4NN2/
	6e+Ylj0f0G5WJYAw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797496625; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JPuryL6Ag0+J1N45RdpEUzT0QyliE79k9Qxv3WPumC4=;
	b=lF4YnGXLArUaEjAM3+6uBvd9fNmH1h4bER5s7d2AEZWM/P1YY3dG62tEyLw+QrbbGzjS6h
	M+0y31p9BiZBSJkRRZRdtW+joieWErq4K+OKolYHZhOnUdj6g4q/EtMtHzkqYWHaOz3LUH
	td6ASLUYaaETWqkdDkE5kN70p8qO8uc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797496625;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JPuryL6Ag0+J1N45RdpEUzT0QyliE79k9Qxv3WPumC4=;
	b=yED0RdJItdMaF/I5L48Nexd1RRIrmGHIAprxDkDn2Kxh59VOaZ3ClP6ntG4R0zPeH4NN2/
	6e+Ylj0f0G5WJYAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 8EFFE13408;
	Thu, 17 Dec 2026 08:37:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 13OUIDGfI2tIJwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 17 Dec 2026 08:37:05 +0000
Date: Thu, 17 Dec 2026 09:37:05 +0100
Message-ID: <87tskcz4jy.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Will Porter <mrwillporter@gmail.com>
Cc: Christian Ruppert <arc@gmx.li>,
	Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Andrews <neil@androos.io>,
	Nikita Tarasov <nik@tarasov.top>,
	Etienne Robert <etiennerobert33@gmail.com>
Subject: Re: [PATCH v5 22/22] ALSA: mixer_audient: Restore cached controls on resume
In-Reply-To: <20261216221853.943461-1-mrwillporter@gmail.com>
References: <sashiko-outbox-273235@kernel.org>
	<20261216221853.943461-1-mrwillporter@gmail.com>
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
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,gmx.li];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmx.li,suse.com,perex.cz,vger.kernel.org,androos.io,tarasov.top,gmail.com];
	RCPT_COUNT_SEVEN(0.00)[9];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

On Wed, 16 Dec 2026 23:18:53 +0100,
Will Porter wrote:
> 
> Hi,
> 
> sashiko-bot found that the resume callback can send a value that was
> never in the cache. I think the finding is right, and the patch below
> fixes it on top of v5.
> 
> Takashi, would you prefer this folded into patch 22 as a v6, or
> applied on top of v5?

Sorry, time is up now and I can't take the whole series to 7.5 in
anyway.  So I'm fine in either way, and it'll be merged after 7.5
merge window in the next year.


thanks,

Takashi
