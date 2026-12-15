Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335909;
	b=bNvxTq33tD8oaJDmVYGiLtxbSJpEDcmUVNaKAvuBg+Tfm8E2K6CL/r/AHIo7J6fpsoUF
	 0z0KzwC3jAT5sFlWWqoVSt8H+AEly5o28/rJPlHalSLkSbAgknFlh6SumBn7FWfyjc8tV
	 rglWQ/7H+gumiLZvkTEThtnzrAlC5BtphVk4S/lrzC4PGA6sHJ6ZXeiG5buGwMFtY+2rV
	 IVQluqOUE2g189RMxG8FM74LWIJNBrswtFAQEdMRneqaiI7L44azCXxDvB6YyXu2VJIAS
	 /+q0rFftgk9ljyXz1vV1zxX6vSeZxPe1ecyIuRwkMMjrLZIt2pJYx9Z2xXga1Cw4Rvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335909;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=Z7ItKZ9YhvWz3Faf4FSsOdvB89o6SzvGLIHN6DmdSQM=;
	b=p9fbjesSoQaw6H62EB/wD9PYdMZCthjailC269ktNW4J9thCWYGOnkNf0ZLQ71pWoJQC
	 cyHJi06YyaODHBlr04oUYsTqAmI/alAke/WKgqqpWfKkzQnTHiB+uKcEcww3OJ5a2/hSZ
	 iE2/AyNk7ETEgQcdYaNIEowRlFT6l4PEYfAFsbcukfzcr7HiTyLv7rApJekIehgf2pJkt
	 z1WUkFoIy0mz46cLQm9WryQ+at8O2K9mj8a2a9RfxijQ1+ZVoOGBWSkJ/+NR0miKL67ay
	 QDgodqrRK030/IX1eH8QIXmvLjxpbqrTiB2wVJxtikayLjChBo9+1Ai8+RyguNkVpMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lrQf3dIT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YCw7Mfcj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lrQf3dIT;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YCw7Mfcj;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D752606A321
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 11:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D752606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lrQf3dIT;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YCw7Mfcj;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=lrQf3dIT;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=YCw7Mfcj
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 32F76221E4;
	Tue, 15 Dec 2026 11:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797335906; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z7ItKZ9YhvWz3Faf4FSsOdvB89o6SzvGLIHN6DmdSQM=;
	b=lrQf3dITG+v1TZRL/2CNcXiZBCu3rTcDjYol7PIse/6IsqQz/RQMzb7hTZ1V5B6J5soU4r
	Tr3iuRIqeQDbxE4PDoZzQosre5r0EhuCJLTgpev2+KEFmIQVIQw72Nbs5F/21XEkO8ILu3
	DJIWG/Qye6jYXC4xqsE6eMwT5C0P9WU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797335906;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z7ItKZ9YhvWz3Faf4FSsOdvB89o6SzvGLIHN6DmdSQM=;
	b=YCw7MfcjbGB4GaOmVJ2w89hgSd14e9OBsWgdvETlToMi2HKo73/XphT+UBNpCuPeBENWfB
	xVy7DMyKyplhsKDg==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797335906; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z7ItKZ9YhvWz3Faf4FSsOdvB89o6SzvGLIHN6DmdSQM=;
	b=lrQf3dITG+v1TZRL/2CNcXiZBCu3rTcDjYol7PIse/6IsqQz/RQMzb7hTZ1V5B6J5soU4r
	Tr3iuRIqeQDbxE4PDoZzQosre5r0EhuCJLTgpev2+KEFmIQVIQw72Nbs5F/21XEkO8ILu3
	DJIWG/Qye6jYXC4xqsE6eMwT5C0P9WU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797335906;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z7ItKZ9YhvWz3Faf4FSsOdvB89o6SzvGLIHN6DmdSQM=;
	b=YCw7MfcjbGB4GaOmVJ2w89hgSd14e9OBsWgdvETlToMi2HKo73/XphT+UBNpCuPeBENWfB
	xVy7DMyKyplhsKDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E83C413408;
	Tue, 15 Dec 2026 11:58:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id j3yaNWErIWv5QAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 15 Dec 2026 11:58:25 +0000
Date: Tue, 15 Dec 2026 12:58:21 +0100
Message-ID: <8733ry4uxu.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Piotr Golonka <Piotr@Golonka.fr>
Cc: piotr@golonka.fr,
	Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH] ALSA: usb-audio: Fix MIDI ports for Roland FANTOM-6/7/8
In-Reply-To: <20261214205122.17203-1-piotr@golonka.fr>
References: <20261214205122.17203-1-piotr@golonka.fr>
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
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -12.30
X-Spam-Flag: NO
X-Spam-Level: 

On Mon, 14 Dec 2026 21:51:22 +0100,
Piotr Golonka wrote:
> 
> In VENDOR mode (0582:0220), the Roland FANTOM-6/7/8 advertises only 1 in
> and 1 out MIDI cable in its vendor-specific class descriptor
> (06 24 F1 02 01 01) on interface 3. Because snd_usbmidi_detect_roland()
> trusts those counts literally, only cable 0 is created and traffic on the
> remaining cables is silently dropped.
> 
> The hardware actually provides 3 input and 4 output USB-MIDI cables on
> interface 3:
>   - Cable 0 (in/out): Synth (internal tone generator / keyboard)
>   - Cable 1 (in/out): DAW CTRL (Logic/MainStage, Ableton, Mackie Control)
>   - Cable 2 (in/out): MIDI 1 (5-pin DIN MIDI IN and MIDI OUT 1)
>   - Cable 3 (out):    MIDI 2 (5-pin DIN MIDI OUT 2)
> 
> Override the cable bitmasks to 0x0007 (in) and 0x000f (out) when this
> descriptor is encountered on 0582:0220, and add matching port metadata
> entries in snd_usbmidi_port_info[].
> 
> Verified on a Roland FANTOM-6/7/8 across all 4 output and 3 input ports
> (keyboard synth, DAW CTRL Mackie Control / SysEx, and 5-pin DIN MIDI IN,
> MIDI OUT 1, and MIDI OUT 2).
> 
> Signed-off-by: Piotr Golonka <piotr@golonka.fr>

Applied to for-next branch.  Thanks.


Takashi
