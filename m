Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.6.132.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185395;
	b=QORmDiuWWEfy5/kgZ/0k7BzWYkSsjT08rAQML/r1uPy9Eh71XqQmlLGhBXUZ4q8W+fJt
	 8v/TijAeZZcnDDPfwXef49H5Q7i3MvNM7HtF3T3SOGzqariXgI26s/ysqkFVchJRQnrSN
	 sktpC9BO8GN4QZ75+/Ya9cZJBplyz/OG7RUR4hFy8cMVRaBFvq/poAWClG5G96hDLNmlo
	 9pqdynHnXNQDrV4Sk79h6Xt3ZpdZi6J9a4/4er43Q8TDV7x2t5RXU2u8JGhuwuTAiAdwT
	 N1o7doY9PsIt5CmG+Vogoa8flYyvNp9xFICOY+DxGjrOxOd5cXygi0vtGG6A/Qv4lBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185395;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OPnc3urw89dKRfCP/zniBMl68mpDYLjSemVXOeGAmKo=;
	b=hqjg39xZw/ghpMKQolau4zBDDiPTOqdzSnn6WhupXz3QF6P4/8BDb66gWWZmcGCM3Kno
	 nTgsr1uEhDYF+3lN56xYjjWD4+dBTsErBi1sD4U95uu43pSv1CSMycdKvunfJvQcl6FDq
	 kHxuX92TL7t3mFxBfYOW33sCSxPvS7uN49tVaehzsm/6qKR5CHXx+BgSZQNDGvAsGjgnc
	 gVcpskhwtQuPCzqJU4GzyjAK7cRTXrDffeNmymTF43kmnRf9/v9rvt63Rpukyf+xAn+df
	 VKQ2G7OQwWlgL9ZHa4EqQU4nAZPK/Ni1ITfeozyjdrHzP1PyyDsLCxpY1m5iVsIhXRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=gMSP9UaA;
	arc=none smtp.remote-ip=74.6.132.125
Received: from sonic314-15.consmr.mail.bf2.yahoo.com (sonic314-15.consmr.mail.bf2.yahoo.com [74.6.132.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98090606A329
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 04:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98090606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=gMSP9UaA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796185393; bh=OPnc3urw89dKRfCP/zniBMl68mpDYLjSemVXOeGAmKo=; h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type; b=gMSP9UaAecM4CcKQOioYstQll0T04pma+9Cq9qkOOvdr9PalfDczkQM4mf84rj1RJc5U82C0d1wMW62mI4oeFndhXOGsGKWeCk1rn+cX1ihbUCrL6KqtFUZo/gRD5nVxL/dN+YAen8gEmhLYa7fx+pEVHRx+7cGa7splhSSTFReSj/UwAfDNVLxEWO0euoZUuIYwcr7cYB90ztsJjsfpmT9ktYt4YD6x3hz3K+4dgyUFzHsJyJLK7HZDOlt0ciXqlTYkeU6awJCop1ntKkgVOdM2IHS0ZbFVUxJy0o7yTg3AUDpUrCfTDHjO9+Ols7Wvt2gUpyOgf7Nv3QYxd1N+5Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796185393; bh=V7MOA1mIr0U6JGfQ5Tx3p47dMG3Q0wgPKVA3gIiGwRc=; h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=PV3RG/g3sB1mWqk7AVtTcHuMsGKIN4o14JwimZIeI8lwTRd6vKfOzctzsZijCoqWNM+qLWUZcd6POosytMn9W8l886zJsES/WptXhYC2iuVIUnmzK+fV8EyDD6A4C+PkSLYlzAUSsy6EicmJ+6qg+aReDWXAmiTILoN638wvu7KAUO6mnUab6BJDwUk/tITi/a5qCV+JeYz2WGC7r+M8uVGjIRPwGoe7MyslQ5cuTuvV9txDQRh91rPEFSb19dcj9O8E1hclKtSaKkF7QBUPY3e+8kL8NyA5tEM3RdqT/G+zmmbWW5xXy6y6vkI4ICgDvDytV7aJNkzoJzNIHC/rJw==
X-YMail-OSG: datl4.UVM1nnAdrPsI5KzvTD35Cf_BVGmYNllZM3gg3OUKRN8c2l0.ASShBkHFG
 f98JwhHOTH5eqnl9gAurte2nAwtHej0d.SU7xwDqvvisuc6ik7Xy.xt79r5wLnZryhu6gGBLb4ZO
 p44_xOuJ8.VC9Bvwybj2K_oQZ_0ZWXWJ2aSslJJ9JpftOZKSXkp3BMnREMOrS8almGfPwwgNrvpV
 93eoPkqIZWqStrwtIPq8c2wpKMSjBR7F78LAvFwxBBUr3K14XR2qCDVViQxljkt5A0Zg0S806xz3
 nnc6U0aDnUyw9Oh75bxMYhjXuywjRyCH2xpALze1CU8Yb1ebk0rqNJ3jFmyT5T9fpAFjCt2ZQ0DI
 Ush9Vwu3UKluk0hUehxTkV6E6uOmCDsCtMm_2D8WKDXBq0.HreY3g5m1KBrYc7QY92aXui.ev3UI
 7cn.5yJWUP_Y2w83rKzu5ng3u1uGs_j9CS0T8pF6qwLpMHdzZlddUogL82rV3xcnzz6g5HAuDGSc
 _RDOWNQazpauvhP9GIy0gVLzOiSRaHLES38LKrW9aMQxVX37mfgs1K7priCAd2gH3SuKcOcP7zcv
 wAHUNXyHGgmKCsEhGtagG4u4VwIv3CPgMDW4RzO3ZTrtfAQFuwQJODDlkR1mXdd1voZn76HcNNhK
 Pdva99XUFnMoNgo_vavO3v6KxDFalX_tWXoTom_qyELnVRnsfikBKZEt09A2_R63e1GdFkq0I_yd
 4M_cc.5sP2Bl9qL.z7qsrKnUT2e_aw4LExxR.JsJFqSSD9LkKfTq6awLiMweVRFzj96.qdEhVAiI
 52aR5ZnY_.GAS9UR02et57p8qHJL_jIeds4K80vhidZV0FENfm72ycXveeX2TDg5m4JhykagkZAz
 nzRPwIg4.hRkPauFqGuKxAG9hXAJltVejtnLu67WcseKqoPr97TLwnla57fRdJgKpa6dYq3RWDnD
 cmU9Zv6gmupMuSmwSTP8ygblKo3bXR8KUXPFuJTLSOdTGmsBXss36mt2WUt3URERqr.hZ7xCOW8o
 vNedNZSPtv7teG4p_lbbjsdBfghX_guKlpYHCVG9xnQhHkupLGjCyPdJk53REgrURRCf1FkgpcY2
 3AzK0WOSh_oQT1Ann_8_7kNYKfeFjTtfvOtbfa2dDq9OSuvb7.S18ApxwhzgxALKVBzmHdX_xAcc
 WVPaf119aSwMKt9SnSzO8yhQ9dp7lsTOW5UXrkZdoCGeOgJg9mbcV71lXx0CE9BBcaJqeqyGhXKh
 aYICqTNqVFYKPOkxA8YNQwB4GUBpVapH28SFvG75_fZIPbOaYw10bta6oQj7msQKT_rByREd_pHV
 fGJ1ME2uFuWQnFacjDvCLuegDvqGASNJQRS2ZUjFLOGaDnjAoL_qlV2.oBcp_aoE.tdWZvT9V8DH
 aJlEU.Om5AHihGQrbGPrWfu4uQAicv7XZXdKQMJuqTWkXZm8Pe7Et6t4y9mfZyiEYhDXeKKwja78
 o6Kakdcute8M78aR7y923nwo5RJTHed1G45JCAnU.FcIo1XM9KdTi6GYNkekn.ZvDwhUDMQES7Zg
 7aZ7Htr4LKDSafc5xaeUWuB4W0CDuGTtMYkNFah2hmAk4NNE8u3Az_ndstjbrlF1vZTUu3iVocjS
 nsN2OnXIh9TOHzKuq5joglK0v1feQw5l7AuxCXt.sf9sevUu7jPwVdWC5In3KGrs2ZoxlUw2XX7k
 FaZgzADV6rrkAjDLl8_ZEz8fId3.BsKBWKDWs0mGWn5E4dA0RmB1B5IltiRpqwCNxHF2YDm0JVLE
 9E2xbBhzjmrcDdZj7lfssuYeO22DhJ..trCjZYxAf_ZU1OrYfsR7mP8Pw0FxnGKkaISEE74nKFOf
 sUupRGdO_uxWcggrL.rLIo85EjVPbK4Z1KHn.MQ5TFvs_jjsF5FEwdMvz6QF0BmhVl5HU13m5uLx
 1.nCEWsrlTQybhRX3TJwx6VT9748tWegEirW6J4a3XNRkkKDt7jzYv.lY0sRUdT7IEHOgARAbOrt
 v2LRiZySrO7mdaY_H4dk7c8AkTXVXwS.OOaha0bwwtZuI99S_UpiAaH7ONA43KDZLMcmh86WtuzD
 QHt.UDTEW3tJh8AOBKItYuFuKS9VHkb3g7GbNg4UOsCvuevYpqKVLiZ2RA2vHgBlXCjB61AEWV8C
 md2yI9DZ6r8G7V00Pzh_TGDsfQ.1XqYUeeMPIG_3ZnQB.UmjV4LPwPS8Ru8Y3hoyOu_13hWih7kk
 JMAuTu35Jf9swX_oxMnFTmDyWC2NZKP5hFZSwOEF_C9qGHf3MKMOZu3SuQkSoSa6CKiOfxwwDLSj
 UMVtTrNR0jnA-
X-Sonic-MF: <miles.ramage@yahoo.com>
X-Sonic-ID: 860a9ffd-281d-4341-a129-ee479d8b17b2
Received: from sonic.gate.mail.ne1.yahoo.com by sonic314.consmr.mail.bf2.yahoo.com with HTTP; Wed, 2 Dec 2026 04:23:13 +0000
Received: by hermes--production-ne1-768f77cf86-d49lr (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID b4832c03f7603fc3738aaf23d9537159;
          Wed, 02 Dec 2026 04:23:09 +0000 (UTC)
From: Miles Ramage <miles.ramage@yahoo.com>
To: Nicholas Johnson <nicholas.johnson-opensource@outlook.com.au>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jamie Steele <steele.jamie1991@gmail.com>,
	Miles Ramage <miles.ramage@yahoo.com>
Subject: [RFC PATCH 0/5] ALSA: quantum: fix high sample rates and duplex attach
Date: Tue,  1 Dec 2026 22:22:26 -0600
Message-ID: <20261202042231.42930-1-miles.ramage@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <59ad0f62-dd4c-4d42-b50a-ab91bf469fb7@gmail.com>
References: <59ad0f62-dd4c-4d42-b50a-ab91bf469fb7@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Nicholas, Jamie,

This series answers Jamie's question about rate switching on the
Quantum 2626 [1]. It applies on top of RFC v1 [2], not mainline:

  b4 am 20260820083646.11383-1-nicholas.johnson-opensource@outlook.com.au

With it applied, the 2626 plays at all six rates, and capture and full
duplex work at 48, 96 and 192 kHz. Without it, the device stays at
48 kHz whatever rate is requested, which matches Jamie's report of
~48,000 frames/s at 96 kHz and a 10 s playback taking about 20 s.

The protocol details come from black-box observation: QEMU trace logs
of a 2626 passed through (VFIO) to a Windows guest running the vendor
driver, which record every BAR0 access [3]. No vendor code was
disassembled or copied.

What was wrong
==============

1. Set-rate request (patch 1). The 0x32 request carries the clock
   source and a rate code (1 = 44.1 kHz ... 6 = 192 kHz), two u32s,
   and is answered with a status word. The RFC sends the rate in Hz as
   one u32. In the Windows trace the request is 16 bytes and the status
   reply arrives 210-250 ms later. With the patch, Linux produces the
   same message sequence: a 16-byte request, a 12-byte status reply
   about 225 ms later, then the get-rate read-back.

2. Cached rate (patch 2). The driver assumed 48 kHz at probe, but the
   device keeps its rate across driver loads, so a request for 48 kHz
   could be skipped. The clock-status event (0x32/0x33) also carries a
   rate code, not Hz ("source=0 rate=4" after a switch to 96 kHz), and
   was cached as the rate.

3. Channel count (patch 3). Channel-count register 0x10200 reads 0x1a1a,
   0x1212 and 0x0808 in the three speed bands: 26, 18 and 8 channels,
   from ADAT S/MUX. Windows streams at those widths. pcm_open() only
   accepted 26, so a device left at 96 kHz could not be opened at all.
   The patch ties channels and rate together with hw rules and waits
   for the register to match after a rate change.

4. Buffer size (patch 4). The 64 KiB preallocation capped the buffer
   at 630 frames with 26 channels and 910 with 18, too small for two
   512-frame periods. hw_params failed at 96 kHz.

5. Duplex attach (patch 5). A direction started while the other was
   running waited until the sampled DMA position was exactly frame 0.
   That position is sampled a few frames late, so it was rarely zero,
   and ALSA timed out after 100 ms (arecord: "read error:
   Input/output error"). The patch detects the wrap from the cycle
   counter instead. This bug affects every rate.

Testing
=======

Quantum 2626 (1c67:0104), Fedora 45, kernel 7.3.6, internal clock.

- Playback at 44.1, 48, 88.2, 96, 176.4 and 192 kHz (speaker-test,
  26/18/8 channels), including switching 48 -> 96 -> 192 kHz and back
  down.
- Capture and full duplex at 48, 96 and 192 kHz, plus capture started
  while playback was already running.
- Loopback with a balanced cable from line out 3 to line in 3, playing
  a 1 kHz sine. At 96 kHz, through direct ALSA (512/1536 frames,
  duplex) and through PipeWire: no missing or repeated samples, THD+N
  -88 dB, harmonics below -104 dB. At 192 kHz through PipeWire: no
  missing or repeated samples, harmonics below -104 dB.
- PipeWire Pro Audio with a JACK-client amp simulator, at 96 and
  192 kHz.

All patches build cleanly with W=1 and pass checkpatch --strict.

Known limitations and questions
===============================

1. PipeWire and rate-dependent channel counts. PipeWire's Pro Audio
   nodes fix their channel count when they are created. Forcing the
   graph to another speed band leaves the device in its old band, and
   every other cycle reads no data. It works with a WirePlumber rule
   per band (audio.rate, audio.channels and, for 8 channels, explicit
   AUX positions) and recreating the nodes. Should the driver instead
   expose a fixed 26-channel PCM and repack to the hardware frame,
   with silence in the missing channels, or keep the rate-dependent
   counts as hdspm does and leave this to userspace? We would
   appreciate guidance before going further either way.

2. Joining or leaving direction. hw_params() and hw_free() for one
   direction stop the shared engine, rebuild both page tables and
   restart it from frame 0 (about 0.4 ms). The running direction's
   position can jump by up to one buffer. This is unchanged from v1.

3. Not tested: external clock sources, capture and duplex in the
   44.1 kHz family, S/PDIF and ADAT I/O, and suspend/resume.

4. The mixer's rate control shows 192 kHz while the rate is unknown
   (zero), which patch 2 makes possible. That comes from the mixer's
   existing mapping and is not changed here.

Thanks to Jamie for the original report and the test setup in [1].

[1] https://github.com/jamie-steele/presonus-quantum-linux/issues/34
[2] https://lore.kernel.org/all/20260820083646.11383-1-nicholas.johnson-opensource@outlook.com.au/
[3] https://github.com/jamie-steele/presonus-quantum-linux/pull/54

Miles Ramage (5):
  ALSA: quantum: send the sample-rate wire value when setting the rate
  ALSA: quantum: track the device sample rate correctly
  ALSA: quantum: tie the channel count to the sample rate
  ALSA: quantum: preallocate enough buffer for two full periods
  ALSA: quantum: let a second direction attach to a running stream

 sound/pci/quantum/quantum.h      |  49 ++++++++++++++
 sound/pci/quantum/quantum_dma.c  |   3 +
 sound/pci/quantum/quantum_main.c |  37 ++++++++--
 sound/pci/quantum/quantum_pcm.c  | 103 ++++++++++++++++++++--------
 sound/pci/quantum/quantum_tci.c  | 113 +++++++++++++++++++++++++++++--
 5 files changed, 268 insertions(+), 37 deletions(-)
