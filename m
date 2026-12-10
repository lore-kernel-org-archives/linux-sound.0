Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910192;
	b=RZ8+Vhwn6IAUSiju0qgmk5Lgmxc4jlAF1+PbnKL+dcJscNOwjbMG1ymjZUMaIGEE/t/7
	 ZA7MjQvNIoAbreLBHxizJd4s7Vke7mY+ooDTabxmcSYn0sivDUM2K6wWZotSqGzoPAj0A
	 VQAuFcEorSricYa0k8TqtL17phTxuoX0fefhODPAsEZN7E3MZpuzJim1EdgQ0sTW29oPr
	 oWFg5PNaWt+Lou2AhQ5OHSFepjp9a5sSkjhYYzJBO9mnyTR/WkaIcMGu8Kpj69vxak7zX
	 YTO9LZkHLcX9j77+CGK7lNlTd7FZNafdHxlZ3a7z0bM87W6qnP7hYEsL5C1T1SOePBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910192;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=Si2Lf92IP/+qoCZ1hNGYCfJxPxKyMcD3XKcyiH6qDpQ=;
	b=HNZCIOu1P0mEosAQ3Ij0Utis0/9P5F33Aql4Hu6CKNXwtPxeT6fiqiAkLdO6uSsMacs6
	 +vbhOHcM0TFDOIIgZeKukyCOrbOe6v02u4gj1EcS9ok0STo9TGFfCujbBEkL+8Rls9hk0
	 dykC52sUTREcTDOw0AnxKpdOumA0YFR2yjwgxKzozkWcrFoIm3Q2IhYv2XWKRDjcS3dUQ
	 ekfq1dhk/cJB3+LvlmbX4lscAIIPdfjAMjfYCjWykt9/ldRdDebrmiwpIUkbxHs9ZAtOw
	 qJnfrlGotVgtVxEtO2YNFrgOeX1LIBQrjSV73m2TWIJTaNJzDxPhA646OUXz7Lxt6Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1fOatb3G;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2G6Y8AXY;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1fOatb3G;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2G6Y8AXY;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93862606A31A;
	Thu, 10 Dec 2026 13:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93862606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1fOatb3G;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2G6Y8AXY;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=1fOatb3G;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=2G6Y8AXY
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id A626B1F7C3;
	Thu, 10 Dec 2026 13:43:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796910189; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Si2Lf92IP/+qoCZ1hNGYCfJxPxKyMcD3XKcyiH6qDpQ=;
	b=1fOatb3GEsO42sPx3QsPFefKihfduHH4izvotptMQHbzkc511PW3K1k/VXZFTCtD4gWUXe
	bAixrOdlpRCTuGxmVxLVohlXDHygnK4N3cbpcYYlbf4ouQyDqAry60IwgxHqTbNZWyzlXO
	w0quxW86lgd/aliUmthiqLFmAAE1I1E=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796910189;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Si2Lf92IP/+qoCZ1hNGYCfJxPxKyMcD3XKcyiH6qDpQ=;
	b=2G6Y8AXYqrkGt3R5Ph40UA2TNAOh5knEzE1filxAT+tu8K7ZhNwoV0+in2eXr6qZvEUECo
	zmHvIh35o7h7QGBQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=1fOatb3G;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=2G6Y8AXY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796910189; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Si2Lf92IP/+qoCZ1hNGYCfJxPxKyMcD3XKcyiH6qDpQ=;
	b=1fOatb3GEsO42sPx3QsPFefKihfduHH4izvotptMQHbzkc511PW3K1k/VXZFTCtD4gWUXe
	bAixrOdlpRCTuGxmVxLVohlXDHygnK4N3cbpcYYlbf4ouQyDqAry60IwgxHqTbNZWyzlXO
	w0quxW86lgd/aliUmthiqLFmAAE1I1E=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796910189;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Si2Lf92IP/+qoCZ1hNGYCfJxPxKyMcD3XKcyiH6qDpQ=;
	b=2G6Y8AXYqrkGt3R5Ph40UA2TNAOh5knEzE1filxAT+tu8K7ZhNwoV0+in2eXr6qZvEUECo
	zmHvIh35o7h7QGBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 16E6213527;
	Thu, 10 Dec 2026 13:43:09 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id MKbfNWysGmtPRQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 13:43:09 +0000
Date: Thu, 10 Dec 2026 14:43:08 +0100
Message-ID: <877bhh8d5f.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Chris Chiu <chris.chiu@canonical.com>,
	zhanjun@uniontech.com,
	kernel@uniontech.com
Subject: Re: [PATCH RFC v2 2/4] ALSA: usb-audio: move fixed mixer range quirks into a table
In-Reply-To: <20261210-sound-rfc-v2-2-945612822bbf@linux.dev>
References: <20261210-sound-rfc-v2-0-945612822bbf@linux.dev>
	<20261210-sound-rfc-v2-2-945612822bbf@linux.dev>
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
X-Rspamd-Queue-Id: A626B1F7C3
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RCPT_COUNT_TWELVE(0.00)[12];
	ARC_NA(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,linux.dev:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Level: 
X-Spam-Score: -12.51

On Thu, 10 Dec 2026 05:54:23 +0100,
Cryolitia PukNgae wrote:
> 
> Many USB mixer range quirks in volume_control_quirks() match a device
> and control name and assign fixed minimum, maximum or resolution
> values. Adding another such quirk requires another branch.
> 
> Represent these corrections as a table of USB IDs, control name
> patterns and range values. Use glob_match() so that plain names retain
> exact matching and patterns surrounded by '*' retain the existing
> substring matching. Keep the first-match order and use a bit mask to
> specify which values to override.
> 
> Leave quirks that require conditions on the reported value in
> volume_control_quirks(), along with the existing microphone resolution
> quirk flags. Apply these before looking up the static table.
> 
> Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
> ---
>  sound/usb/Kconfig |   1 +
>  sound/usb/mixer.c | 279 +++++++++++++++++++++++++++++++-----------------------
>  2 files changed, 159 insertions(+), 121 deletions(-)
> 
> diff --git a/sound/usb/Kconfig b/sound/usb/Kconfig
> index b4588915efa1..8e46bf822e31 100644
> --- a/sound/usb/Kconfig
> +++ b/sound/usb/Kconfig
> @@ -17,6 +17,7 @@ config SND_USB_AUDIO
>  	select SND_PCM
>  	select SND_UMP if SND_USB_AUDIO_MIDI_V2
>  	select BITREVERSE
> +	select GLOB
>  	select SND_USB_AUDIO_USE_MEDIA_CONTROLLER if MEDIA_CONTROLLER && (MEDIA_SUPPORT=y || MEDIA_SUPPORT=SND_USB_AUDIO)
>  	help
>  	  Say Y here to include support for USB audio and USB MIDI
> diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
> index cbc91746c619..05998d20a2be 100644
> --- a/sound/usb/mixer.c
> +++ b/sound/usb/mixer.c
> @@ -28,6 +28,7 @@
>   */
>  
>  #include <linux/bitops.h>
> +#include <linux/glob.h>
>  #include <linux/init.h>
>  #include <linux/list.h>
>  #include <linux/log2.h>
> @@ -53,6 +54,128 @@
>  #define MAX_ID_ELEMS	256
>  #define MAX_UNIT_DEPTH	16
>  
> +enum {
> +	USB_MIXER_RANGE_MIN = BIT(0),
> +	USB_MIXER_RANGE_MAX = BIT(1),
> +	USB_MIXER_RANGE_RES = BIT(2),
> +};
> +
> +#define USB_MIXER_RANGE_ALL (USB_MIXER_RANGE_MIN | USB_MIXER_RANGE_MAX | USB_MIXER_RANGE_RES)
> +
> +struct usb_mixer_range {
> +	const char *name;	/* ALSA control name pattern */
> +	unsigned int flags;
> +	int min, max, res;
> +};
> +
> +struct usb_mixer_range_map {
> +	u32 usb_id;
> +	struct usb_mixer_range range;
> +};
> +
> +static const struct usb_mixer_range_map mixer_range_quirks[] = {
> +	/* M-Audio Fast Track C400 */
> +	{ USB_ID(0x0763, 0x2030),
> +	  { .name = "Effect Duration", .flags = USB_MIXER_RANGE_ALL,
> +	    .min = 0x0000, .max = 0xffff, .res = 0x00e6 } },
(snip)

I'd rather factor out those device-specific stuff into another file,
so that mixer.c becomes more agnostic and serves only for fundamental
stuff.

My original plan was to move the code in mixer_quirks.c into
quirks/*.c with split to each different one, and move
volume_control_quirks() there, too.

(Maybe better with quirk/mixers/* instead of quirks/*, as I have
 another plan to factor out other quirk code, too, not only about
 mixer stuff.)

The idea to use struct usb_mixer_range looks good.  So it's rather
about the question of the code organization.


thanks,

Takashi
