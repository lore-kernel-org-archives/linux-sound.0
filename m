Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339856;
	b=wGmgbgpIx3nT+/DGw929tFp38+JeTiY1XNDB/cmBBiW/Hkwa3N8KDwWJ/I/C4Obk2jcN
	 DzFvO+Ef6zT+cDvLr9MzJHX4afCWT6Y8dNRkp/DnkD7bE3xV+RXKQ+x/YbbMQ1IefYJ+x
	 sij6el8gXlWMhmbOVWL679h8x8n+cKPbvgw2cyXsTCRmcu2rVIWGSkRNDFyUeOEU9YLoi
	 KgcJwRaGL0SotqvmHFGogeMkhiHtYRnqAueFhYQIi6uNontRBnLoNRsEbdhpC6bTRtn3C
	 IKO0/h2acje9X4bicImLMBOysNrc0NWWI4myMILkWOJzOdMcTiiVISzXxiu179BfMlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339856;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=b22MdvQ+wg2wYGGEOxezIcR6/BSPOxPOOIs8Kal+hGs=;
	b=WKGTsf63eAXWxf3UyNJ27KsEftKTBiQrSgbPxqSlLVmfXWM+W98Xtqu6WbpzLgo9iW6M
	 KdxTGtusZ55raLljGbbbTOvgiKy/EA+shuA+/K7Ai2UFYg1pq9Sqs2lGy6iI6/oV3UMsG
	 Upm/IHTkDacNb5qE8LpsSSoCJWcSDq11Axn0yNBuxo3MEzFH7OimS8z7PY5BDDImOjQ2G
	 RKKm2BFKuxcVBFyH3gkIOsEsGU6zzkatmeq6m9OPQjJbEyIGVv4qV4Rw8TUHqSuIxPY3w
	 leyAQxDgMf8Fggu76/t0sHyO7Ihw7coD0q3VO0qAs58uYGfTWeJ/SXMIiIG+K8U2sVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=K+7xo3gP;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+LNuYHFw;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="LDm/ik2t";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MFr+8yhs;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46311606A338
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 13:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46311606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=K+7xo3gP;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=+LNuYHFw;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=LDm/ik2t;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MFr+8yhs
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5DE8B1F7B2;
	Tue, 15 Dec 2026 13:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797339854; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=b22MdvQ+wg2wYGGEOxezIcR6/BSPOxPOOIs8Kal+hGs=;
	b=K+7xo3gP/ityqAo9vSM1PHJQvZgCQmBrIbM9AWrUl9YZdgDXoTIDDZBkkYPOSGf89OD6n9
	EvQ3ZaS6Wu0H3B4qBdmy/p2eKzgrQbkP/RuqSgDkbPncxv+B1S333sowHETB4JPLWfczAM
	WqKyYzkpl6fRC10PTfTfUgkkB7R2tws=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797339854;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=b22MdvQ+wg2wYGGEOxezIcR6/BSPOxPOOIs8Kal+hGs=;
	b=+LNuYHFw5pYvFRQktQRn/pciKgalDt/Hn+uZvRqM/qSRpD5iv/kVdFQbI1UxFw0drpMdMo
	yzlU2tUd80fhxFDQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797339853; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=b22MdvQ+wg2wYGGEOxezIcR6/BSPOxPOOIs8Kal+hGs=;
	b=LDm/ik2tP8Bo4Ux8vmiRFxOdg7hNdHTqU859t9zbv4m9vU5MfQhXkdO6d79FF0Ip9XHL81
	Db19AimYIxolwSJuovC71DK23vgsXZCU96AO44oO/gdYtX5rqK48NuLJEVSbtEUjv9hKvr
	6lnZE+uY2tvB8zhcFlmyCUa2/srFhrQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797339853;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=b22MdvQ+wg2wYGGEOxezIcR6/BSPOxPOOIs8Kal+hGs=;
	b=MFr+8yhsQagYUO07cef2VpB+Zghi876gi889fCcJCYUldV8jI4MN1n26jjRDUTO6gsq7s4
	HGMrhFHi3ePZjxAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 431461344F;
	Tue, 15 Dec 2026 13:04:13 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id D+jPDs06IWsqBgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Tue, 15 Dec 2026 13:04:13 +0000
Date: Tue, 15 Dec 2026 14:04:09 +0100
Message-ID: <87qzfi3dbq.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Ilia Chachanidze <ilobilo0@proton.me>
Cc: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org
Subject: Re: [PATCH v2] ALSA: usb-audio: Add quirk flags for JLab JBuds Lux ANC
In-Reply-To: <20261215-jlab-jbuds-lux-anc-v2-1-7587e0d816f0@proton.me>
References: <20261215-jlab-jbuds-lux-anc-v2-1-7587e0d816f0@proton.me>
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
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,proton.me:email]
X-Spam-Level: 

On Tue, 15 Dec 2026 13:55:29 +0100,
Ilia Chachanidze wrote:
> 
> The JLab JBuds Lux ANC (3654:4a55) fails the sample rate query on
> connection, which logs the following errors:
> 
>   usb 1-5: 1:1: cannot get freq at ep 0x3
>   usb 1-5: 1:2: cannot get freq at ep 0x3
> 
> The device also produces a short burst of static when the USB
> connection is established.
> 
> Set QUIRK_FLAG_GET_SAMPLE_RATE to skip the sample rate query, which
> removes the errors, and QUIRK_FLAG_IFACE_DELAY to add a delay after
> interface setup, which removes the static.
> 
> Tested on real hardware by setting the quirk_flags module parameter
> of snd-usb-audio to 3654:4a55:get_sample_rate|iface_delay and
> reconnecting the device. The errors no longer appear in dmesg and the
> static burst is gone.
> 
> Signed-off-by: Ilia Chachanidze <ilobilo0@proton.me>

Applied to for-next branch now.  Thanks.


Takashi
