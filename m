Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085357;
	b=2kkSp4lhkkjtceLAeu9HTybobMfc5YK32sT/+xL4D5zGiRg7wN3gY/dM77KGUM6Lj/jc
	 YO8Po72b+lqWSlPeVNhyQTDtb0axzTJeOkRWDWudlBYFtxt7B4ZsvYlB7fJ6hN0n9nedE
	 48fJMyiQDIl0pMQAJxe4ys6OERnnDDoY9g45bwRE50ajQ4cEHf91uc8HKEoHJzyu1u7Ef
	 d699bQVoVJlb/SoyJs02f6C+lscKfMeZwuN/RL6H2Vez8CyOEnLUcxvbI54IuK7g8+13F
	 IYPNY6704xNG+MBcH57J7eSF9kDr/qiTa6JEqpvbzhX3RdYdZRrqvI4ycowqWcG4oWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085357;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=lYYiRUyW9mVa8mnRQaPuop+6/DM8rNg4Omgrujb3wTw=;
	b=xpSPC6comK4LVrL6QQOcxJwjkxvhZwEMaRu5wPU3reADmjefqSjCVaEYYxP6NSRbh9F5
	 pFWEmA4Bkt1rd4/1nHNwOI7bMZI0iCxgHhT8UnbFBMnbMDQp7AWToA8ieNe/SKa/QFY2r
	 5a1p4CsGzL1TjW2P3LeA/dMI7uIKVlaP/++y8MtvEKh3eQLlIHr7iovSHlkLJNVELs8aM
	 h1qlWBY5Hh9nI6KjxvrSEB3uEhfk56W24UJirXWq4r1TNXcCt0oRRkwvgQpxVd1pbtXiA
	 R9XVRyWHDY6HCZapH2DUZCbPuJcTNj7x8O60Pa53eSKWKFvx+S8G48igURQ+xc4RVCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hOPCYqK4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HH6SaehE;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hOPCYqK4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HH6SaehE;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9059606A31D
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 14:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9059606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hOPCYqK4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HH6SaehE;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hOPCYqK4;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=HH6SaehE
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1D656224A0;
	Sat, 12 Dec 2026 14:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797085354; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lYYiRUyW9mVa8mnRQaPuop+6/DM8rNg4Omgrujb3wTw=;
	b=hOPCYqK45TdzIFqAkKo5VsiCRaapLcXPt2dE4lcHIvclrQUhXxCFGbnFXEniruL2m/QgLM
	RKncRi63O1L/IPUngxFW6CmUGKG12M4CDlLyiho2YTzNr02ezpELkMV75Eu217YAamTBPI
	EkBmZR5EaIwtucfBqrmS8qvYZSjWlyQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797085354;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lYYiRUyW9mVa8mnRQaPuop+6/DM8rNg4Omgrujb3wTw=;
	b=HH6SaehEWjDj+xUtI4LSpZbTorDmAC+Wt75Z7+Pv3p4hSQx0ymw3pfLGn1tbG2DjmN7Dmk
	oKpnS/nmcPRixeCQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797085354; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lYYiRUyW9mVa8mnRQaPuop+6/DM8rNg4Omgrujb3wTw=;
	b=hOPCYqK45TdzIFqAkKo5VsiCRaapLcXPt2dE4lcHIvclrQUhXxCFGbnFXEniruL2m/QgLM
	RKncRi63O1L/IPUngxFW6CmUGKG12M4CDlLyiho2YTzNr02ezpELkMV75Eu217YAamTBPI
	EkBmZR5EaIwtucfBqrmS8qvYZSjWlyQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797085354;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=lYYiRUyW9mVa8mnRQaPuop+6/DM8rNg4Omgrujb3wTw=;
	b=HH6SaehEWjDj+xUtI4LSpZbTorDmAC+Wt75Z7+Pv3p4hSQx0ymw3pfLGn1tbG2DjmN7Dmk
	oKpnS/nmcPRixeCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AC863134B1;
	Sat, 12 Dec 2026 14:22:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id KbL1IKlYHWulSgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sat, 12 Dec 2026 14:22:33 +0000
Date: Sat, 12 Dec 2026 15:22:33 +0100
Message-ID: <87bj6qwpcm.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: "Geoffrey D. Bennett" <g@b4.vu>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Don't wait for interfaces a quirk rejects
In-Reply-To: <ax1HUrRwXPB7vT0K@m.b4.vu>
References: <ax1HUrRwXPB7vT0K@m.b4.vu>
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
X-Spam-Flag: NO
X-Spam-Score: -12.30
X-Spamd-Result: default: False [-12.30 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RCPT_COUNT_THREE(0.00)[4]
X-Spam-Level: 

On Sat, 12 Dec 2026 14:08:34 +0100,
Geoffrey D. Bennett wrote:
> 
> find_last_interface() records the last interface that matches
> usb_audio_ids, and the card is registered once that interface is
> probed, or at an earlier interface if the last one is already
> claimed. A quirk with a fixed ifnum makes usb_audio_probe() reject
> every other interface matching that entry, so when a rejected
> interface comes last, the card is registered only if that interface
> has already been claimed.
> 
> The DOREMiDi MPC-20 MIDI pedal converter uses the CH345's USB ID
> (1a86:752d), whose quirk has .ifnum = 1, and also has CDC interfaces
> 2 and 3. Their union descriptor names interfaces 0 and 1, so cdc-acm
> doesn't bind them, and the card created at interface 1 is never
> registered.
> 
> Move the quirk lookup, including any quirk alias, and the ifnum checks
> from usb_audio_probe() into helpers, and have find_last_interface()
> skip the interfaces the probe rejects. The QUIRK_NODEV_INTERFACE check
> is included to match the probe; the current entries reject every
> interface of their devices, so no card is created for them.
> 
> Fixes: 6392dcd1d0c7 ("ALSA: usb-audio: Register card at the last interface")
> Cc: stable@vger.kernel.org
> Signed-off-by: Geoffrey D. Bennett <g@b4.vu>

Applied to for-next branch.  Thanks.


Takashi
