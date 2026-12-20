Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797801824;
	b=vddOGSECu4B+Gdc9VKXAomzm9KSy54hpkmI92v1YiQNZC+MMvjacOyVx8YPnIC20rCBO
	 eU92ReBzomb/8gjXWQWWIACwDqMGHS1BalfISkSp1PRwK1EaojdTBqjnZrGsEJdL6DiZB
	 iQsgPHDAUAiI8pS3g2vDa3Gsq0n86C1A27uFW0FYzunEkNVyLOE1uM9bUg2tN2u3onCqq
	 A3QwMPr8IvpDX4pj6jhXKMiA4ZQRjyHt8akf1nrnBu3bNu1yPU2R2QhCgoKec/t7JD2ZG
	 eWStodS/5rSn3hpplUKR1eHc5k01PmDa3YUjeRrSu+abS6Urn2ExGcBW1wWtVu8/DzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=twMwXARPnC2Rnz4MK39C05l7rqSICjroElRJMtQNaY0=;
	b=OCeEkVnKPw8ssfUx7fNURXDBAKfMf8fUotxrgDK+gzg15DnYvl6t+QcM8Die2/PJyLfi
	 LVqI5yyg1FhKbbRbvi1tp4VX/L7XJGx8Mx4jC/DsdEYu7fRezfHuaWddUgyjYdBQePjQZ
	 UjgCaNBsvfaruRiNMcViD7GTts3pLcJqRGacQRVRJZyMVBcV/PiFMBroFqSob2z6Szl0S
	 jj63EVBKo3paQ1yTyPMka1QDq4LJSjEf94TOq5vWVlV2JjUMmGSx0hNRhATzr5AYxBqu+
	 LQiT1Xejg6T4yrXmVWKmFLzc7txmn7c58L95kIeieZtGA7wbq/lw50HQ2SDvMaL4jBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DbDg76Ra;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB7A8606A31A
	for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 21:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB7A8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DbDg76Ra
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-681f48a0295so221784d50.1
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 13:23:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797801823; cv=none;
        d=google.com; s=arc-20260327;
        b=Yd0Zt6TpTaqvk0qr38po2kBNVWD8iNaWW+ai7RZMNPvWIgQpCYXuNEX8RQf5z7ZKvX
         Swp1CPBehkac+dltCnoH9KWRRR561p1LYgS4+mJ27mzlEYQ0wSJ8fM7M2tmbik2ZqejA
         a2atqCwweOpwTLeaKxrG1/dI7IBqKnqDRrydNWws/mEHjZhEQqXz42iHZQMpsM9P6xFM
         aqePstN3ybVRLQ3eI+DAbDnMgoYiV69503RsUiL2HwmfHtyM7kKDUAPmkfyQGwobe9j5
         DJQg2u5CtC5y+x+RqNgG9IipsjXU+uB8lj8uipPIv/Rf8pz1zWpXLjFCOQlnsfH06w+g
         YE6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=twMwXARPnC2Rnz4MK39C05l7rqSICjroElRJMtQNaY0=;
        fh=qO3U6zKpit07miVE9sI0BKjuFU4nhV+xhcltOtkcJ14=;
        b=MbuLgEnTUPXm3fYqPhMwEzDfh7V3PkWRPTLbrJjcWJk1+K+xb+OxcaYvhbFHZYOnjR
         +vCsQ/qKH5Ih0vVc/0RJCU/fWcW9K2nknaeh2KCxKhHWLG+r8O+lAgwuTIre9RWJEDvB
         eacaO6pdryY3+KfOqlyuxZ1qc45on0WZav+jshRWxkLldB52uQVcaO3CkrWQhPsh9xk6
         ylJEhD2swl++9MPpwPxUA08gTASLUIXEjyv+8yoFGOkSiR63WPNSeJrbDDpjDTnbl0Gp
         Tiaz8vZ1Nvk5nq5dIOFOrkQb6NnJsRezsehoccFlXT9KAExqMv4ClizFLDeLeYj6W00w
         rjrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797801823; x=1798406623; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=twMwXARPnC2Rnz4MK39C05l7rqSICjroElRJMtQNaY0=;
        b=DbDg76RaBTAhhv4k4O8NkBWoM6v0rjpm3H64TUieDyWI5Z2kLlZSVOYeQzOMo+HZXC
         F3wQEw6Pxn6QeAQyJHKhpTo6BPj0Qco9+x//9U4guy0Cor6xsD/FsMKisT8HvoJbU9Zb
         EWSaBv4vtTTspOKfE3C3439RJANHRtMsRUs8snLU5AYG+KVWQcTHtXTPQPqzK4mJ0P5O
         kbcnTFAXbkBkOf8wBzhyvrt6wJe6WeDaz+D43usOCRjUAYM1xuyZH8k9MRyhVgdE97F0
         zSWuQJ/a7vIR/GBZV7TA6AK5E7lRFsP0cCyjXBFJid0w3cFkpsO/ZfAZHMLkg10FCVj5
         axFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797801823; x=1798406623;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=twMwXARPnC2Rnz4MK39C05l7rqSICjroElRJMtQNaY0=;
        b=xO0p+Aw0LE6Xs7DJBxeiGxr4C7TnJsxSzsFu4N/1s8jE/9AKrCABEijZw+TwLACSl3
         p4VsacEL8t5pCWy/6cHRmlKiR3p9iLtOZdtuSUw93smNGxBLcuh/iPi1UpRviTxg0l3k
         UKeDs9MUPHsexq1I0cZzKdRHK7JDWoHyf8NPOQBJQNSw+BXsHfCZN9wF61VA2Qf3P42B
         sdwKdp+H4XictmeIeHTjmqsAPITveLWOCXnAM4gLyFo28eZH6OONofD5hS49+HuAuJfO
         4KA0qjBJzvisdmqc3XHNfmJWECNdXVuoLeVKalmICIba001mN/vDNeasHoobWhWLfOiY
         94dg==
X-Gm-Message-State: AB4q+uGfa2kVXjM5ZF0b+Nt5770Vza3boPdxq99TfiTp1/v5XG7xsnra
	i+QX2lof1SmfY1fztVKkeyrOBLFj8Enl7L9DBQmt6AU5PnV4VG0tgUzpavh/flHhGbDD4RThmJp
	q+NPUo8/ROnBHi3Vil0nKyuH6PRFaWjUEgCAwfSY=
X-Gm-Gg: AZFdTZcsK1mzAkf6mHNm46R51Kj6QUsOZZxXAIH+Z5w+JJ/fhLRpG/FaKS3e3QL++H9
	yWw+36O8j+tonDdofFfh25eUHMI7Yxjit+D3X0zaqMoVcEVMaHmb1bB9gGY8kBsbd20kVJSvlRl
	ntfmQOSjZoNGw/P7E4jVMZRy9LO/PUhGpoXwd2gyOr8NqiDQ4GfrT5JSj54mGSUzwMQlF5E2+zE
	8Cl9Javx0Pgo9zWlQvm/QGY6Aq5cl9QyFEkklFXX0xQSp/+T2ZydETrxJQBYItVgmeCuwX1fdyX
	YUMS85PUpnq6eh+cm/fdBG2bM8ZUCGPnmP5CdcjJni/eYtikgzop88Yt7TQSzor6E5TdxH/I6h5
	FzPG3oeTsh33UT+OueG4YFm/w1VveqTFEIJ2tsVacQASE3S7+POWLW8KUzQ==
X-Received: by 2002:a05:690e:1909:b0:681:f162:1659 with SMTP id
 956f58d0204a3-681f162175amr490177d50.58.1797801822868; Sun, 20 Dec 2026
 13:23:42 -0800 (PST)
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?VMOzdGggR8OhYm9y?= <tothtechnika@gmail.com>
Date: Sun, 20 Dec 2026 22:23:32 +0100
X-Gm-Features: Aa3M54rdQyOWNirCdmbrUBS_jBDMjqO2Tp59WrUJESffhrUTfaeRxld4ihT5RwQ
Message-ID: <CALg4qWF4JD24apaF6yXwwEo8hsA65VMayQQvs3D_OH9J4HQ8cA@mail.gmail.com>
Subject: [PATCH v2] ALSA: usb-audio: Add native DSD quirk for TT-DAC (16d0:15a4)
To: tiwai@suse.de
Cc: linux-sound@vger.kernel.org, =?UTF-8?B?R8OhYm9yIFTDs3Ro?= <tothtechnika@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

TT-DAC is a USB Audio Class 2.0 DAC with an asynchronous explicit
feedback endpoint, based on an NXP i.MX RT1011. Its USB ID is 16d0:15a4.

The streaming interface has the following alternate settings:

  alt 1: 32-bit PCM
  alt 2: 24-bit PCM (4-byte slots)
  alt 3: native DSD, Type I, bmFormats =3D RAW_DATA, 32-bit slots,
         DSD_U32_BE byte order

For native DSD the clock source is set to the DSD bit rate divided by
32 (DSD64: 88200 Hz, DSD128: 176400 Hz, DSD256: 352800 Hz, DSD512:
705600 Hz).

Without a quirk the alt 3 is not exposed as a DSD format, so players
cannot use native DSD and fall back to DoP. The device has the same
layout as the other devices in the altsetting =3D=3D 3 group, so add it
there.

Tested with native DSD64, DSD128, DSD256 and DSD512.

Signed-off-by: G=C3=A1bor T=C3=B3th <tothtechnika@gmail.com>
---
v2: v1 contained a malformed diff. This one applies with git apply.

 sound/usb/quirks.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2285,6 +2285,7 @@ u64 snd_usb_interface_dsd_format_quirks(struct
snd_usb_audio *chip,
  case USB_ID(0x16d0, 0x09db): /* NuPrime Audio DAC-9 */
  case USB_ID(0x16d0, 0x09dd): /* Encore mDSD */
  case USB_ID(0x16d0, 0x0ab1): /* PureAudio APA DAC */
+ case USB_ID(0x16d0, 0x15a4): /* TT-DAC (TothTechnika) */
  case USB_ID(0x16d0, 0xeca1): /* PureAudio Lotus DAC5, DAC5 SE, DAC5 Pro *=
/
  case USB_ID(0x1db5, 0x0003): /* Bryston BDA3 */
  case USB_ID(0x20a0, 0x4143): /* WaveIO USB Audio 2.0 */
--=20
2.43.0
