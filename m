Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798818474;
	b=GnnflP3Q0HfP1bqunjCwpmS85lhzlkmCRuzRlQDWCTp7A4enEiuDR5C4Q0AYMPFQw+jB
	 VA4BV/KUgTFyJm9gVGr+WJDdXH8e5iG11N44RRavK4MydFpP1KiwZlk0cLGaU19ooItno
	 CwfRNBCJU8V9Z7I6ccEg0myyERnNMhQJbMq1EInxAHo4jgMXpmxC3HGVz7A0all9nyZGI
	 7ZHvoHj4wAgUjVzQkkKQ+T7QKzh5OVHnIbPJ65uLDzMAp96GuePVb56E6dOLTDOYhOWe8
	 Pd1FoysDuIIRIact6wm7Q/lNBkoffQKYfndiH0HqYDFC17NCwInG9Y1V1Z7b7i6SIdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798818474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZVRC5KoQ+ESkM8ZabgfoROcT5yjaL2PvXQpGQFXYCLQ=;
	b=AWTjRg9SmPyrigncCkpDZRPNC45dDfhIxOro3H4Q6N+08YfRmafcsW2QMIlYab1r9cQh
	 7rO1GMAfrVCMjc6tbP+peDU0DGeztEoHLyqhs3FIAHZEbvSNctmmtdQX4B7vnsJCSGmyx
	 lvrkK36fH73vodWSvVkD86+lynHwcaX/SEZpVxHZn0brY3Bmll7Hn9J9AxJhe2VXVeRCj
	 IRCpOfYSPg2ZWf9IaujSt8nPVKPnyELQxpxweUE8JaMLBVp+RGAwHpL2e5I6uGd/FATFa
	 4MJkEoOQuWg0sbCps2n/Tr12iWhRXS5P/WXpV/M1SvD9m26ufDT5L2QLVf0JUJ2j52Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WaP/rKHf";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31140606A683
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 15:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31140606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WaP/rKHf
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bdc56e6f2bso2721055e9.2
        for <linux-sound@vger.kernel.org>; Fri, 01 Jan 2027 07:47:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798818472; x=1799423272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZVRC5KoQ+ESkM8ZabgfoROcT5yjaL2PvXQpGQFXYCLQ=;
        b=WaP/rKHfe79A1AqVjMRP0z8JnPLIRci+fn9/wFiv3sX1JqU+7FmQKGNHE//RSmCS1X
         GS7MkUBxzMjM9bmUnKmviYLkuP0vSkl6I2s4/oFfuBFdEZJ/GNOtXfBoWACjIPlRcVxK
         DE8/j2F6dSAwRaYoyO2l0mauun0Epn3ckpxHhae4t6QuEF8MQ2AndlXXwlGkKd+FoEpN
         wBAAp9CnFDCeAjzh8d369gu1x20LzxsDt9jiswxXANFEil+gLCe+6eDd87Bw8URgPSvK
         gEcfa4wj5/MNAn/3v4pQpBerhF1sK8M/1gWTk21XCQ8ceLYkKcQPHBzc2j1KRPUdYwTt
         4MQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798818472; x=1799423272;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZVRC5KoQ+ESkM8ZabgfoROcT5yjaL2PvXQpGQFXYCLQ=;
        b=dhI7XcDNpVMLiMsfpEP+DLLCTJBv24HE24RHSKpk4jJPehduPaFCRHbKX1gu6vcxbf
         7ngOtSYRZSXFTllFNMpMnGCUtl0LifD44tR38vF69TYhVQiI91E5AGO3iBuVGZix7qwj
         qNcGJbZ69q9ICm5Y/bpK7HNWdMqJ52dEXoEpcysolEfXE3hJz+f3gQ+ORn/uBEkEw7nZ
         LIHl5hnGuHJu2GJjU7o4eLi78ZZoQTmInlRxOxGSdMwSnMrL6L8Wro4jTkRKp7QQ6rM4
         TRqnrJC0E4TrMv2tskytq2oBhNbAim6zGtzWwk3NFM133dku+A+4oBkHzKI2IMCZDHys
         ANng==
X-Forwarded-Encrypted: i=1; AL+hErGMgdiaenPx/OVKJ512UIc4MGoBoONE5733SZnkS5up3dhJHcUU7SKHRKWvBrleyAOpmTYYoCx1a+Z6kA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIyTUzOj5nvSkjvYEg3YZHgfrTQr1P++0ploygnRIWgI/xl7YV
	SA1TynUbbkYfjun/NZiWVKEJLPsqJcohF13RurqaE724jyn/OnC6sTta7Gvye23HCTM=
X-Gm-Gg: AZFdTZdGh+fJpY1tREbAUpeD51PgNHQ0dxOfftYm8Xk8xRGoTQ+35BluM1ZczjFlBkW
	KPaxqg/nFO/XHSqJHgXS4jTNfa1CEJvIjjCnhYoxmgkG/3n/9hQC5hPxLYMghNdFgd86+5sNlzg
	jHX8xDsKGB+WjWUp5sfz1D++YugayOB8PFweUgcQ8kQZ+9o8wkrRoONF0VN/b0W0fFnsywKw0Xf
	W9aUoNEaso6AAswn9QauPbEV4Z7LD/xuKSLUWfCibQ+vlIMJP9t9kA+GlCKuyWhYiqyGtV1qr3Q
	iMNhov2QClPEFyaQPpbPJxCg1iXhE39JlAPj/ff8xmU+vVTu8QOY3ETrwrBqXIws6onH9pAwqjT
	QTY/bO6GI0rh7r9QiWiHAPLETM/RAQZyTVQ1xxjIkh9OYr7Ys+fpbJktsXGmEfBqi14nO1E1PIa
	wO8RKE3hoq6bHi/RDuqFEMPKmPauJV7cYAUkXlnd8TjyYqXlS8CbMpaIzXyhI5BilUZsQUaBP5J
	RZR3XuVObox3HMGBaNXu9kIZsdJDC/SJwfFXNrhcMaL6RAEjlP7TlJKGCYdHhYw5tDLhc2Sj/sx
	OOSasBqOVyS6opx+3yNHVd7IDgE8IomJkCZg5FVkcz0bFNF5DHeFdhuF+bZIPY68eV5a5otsXzz
	3gSkd5pQ7hWvp0JYwyEyG819a+PlqJOs=
X-Received: by 2002:a05:600d:650f:10b0:4bf:4757:759e with SMTP id 5b1f17b1804b1-4bf475776abmr52973665e9.2.1798818472384;
        Fri, 01 Jan 2027 07:47:52 -0800 (PST)
Received: from localhost ([159.26.101.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm958229755e9.8.2027.01.01.07.47.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 01 Jan 2027 07:47:51 -0800 (PST)
From: Faisal Mumtaz <faisalmumtaz89@gmail.com>
To: srini@kernel.org,
	broonie@kernel.org,
	lgirdwood@gmail.com
Cc: perex@perex.cz,
	tiwai@suse.com,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH] ASoC: qcom: q6apm-dai: don't requeue capture buffers on close
Date: Fri,  1 Jan 2027 18:47:33 +0300
Message-ID: <20270101154733.60504-1-faisalmumtaz89@gmail.com>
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

q6apm_dai_prepare() starts the graph, queues the capture buffers and
marks the stream as running. ALSA calls the STOP trigger only for a
running PCM. When a capture PCM is closed after a prepare without a
start, q6apm_dai_close() stops the graph while the driver still counts
the stream as running. The DSP returns the queued buffers,
event_handler() queues them again, and the graph is closed with them
queued.

WirePlumber opens, prepares and closes the PCMs for every new session.
On a Glymur CRD running 7.4.0 this leaves 10 read requests without an
answer each time. At the tenth session after boot, in 4 out of 4 runs,
the DSP stopped answering commands:

  qcom-apm gprsvc:service:2:1: CMD timeout for [1001004] opcode

There was no sound until a reboot. Opening, preparing and closing only
the capture PCM in a loop ended the same way. With two periods, a trace
of the messages to and from the DSP shows for each close:

  APM_CMD_GRAPH_STOP sent
  2 buffers returned, the same 2 queued again
  APM_CMD_GRAPH_CLOSE sent

During one stop, 8 buffers were returned and queued again 32851 times in
total within 0.49 s.

Mark the stream as stopped before the graph is stopped, as the STOP
trigger does. Commit a81d29df131f ("ASoC: qcom: q6apm-dai: queue
playback buffers only while the graph runs") did so for a second prepare,
which had the same problem.

A capture buffer that the DSP returns just before the stop can still be
queued once more if event_handler() has already checked the state. The
trace has no such case.

Found and fixed with the help of an AI coding assistant (Claude Opus 5.6).

Tested on a Glymur CRD with 7.4.0 and pending display, PHY, Wi-Fi and
SoundWire patches. 7.4.0 lacks a81d29df131f, so the tested module also
marked the stream as stopped before the stop in q6apm_dai_prepare(). In
each of two boots the DSP answered every command during 30 sessions in a
row and 130 open, prepare and close cycles of the capture PCM. A trace
of each boot has 7 capture closes, with no buffer queued again. All 18
graph stops in it were followed by a close, so the change in prepare
played no part. In the second boot, tones played on the speakers were
then recorded with the microphones. In a third boot this was traced until
both PCMs were closed: 1388 messages sent, 1388 answered, no buffer left
behind. One command timeout at boot, for 1001021, occurs with and without
the change.

On top of a81d29df131f, this patch was only built, not run. No other
hardware was tested.

Fixes: 9b4fe0f1cd79 ("ASoC: qdsp6: audioreach: add q6apm-dai support")
Cc: stable@vger.kernel.org
Signed-off-by: Faisal Mumtaz <faisalmumtaz89@gmail.com>
---
 sound/soc/qcom/qdsp6/q6apm-dai.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/qcom/qdsp6/q6apm-dai.c b/sound/soc/qcom/qdsp6/q6apm-dai.c
index 3d667d7..999bc13 100644
--- a/sound/soc/qcom/qdsp6/q6apm-dai.c
+++ b/sound/soc/qcom/qdsp6/q6apm-dai.c
@@ -717,7 +717,11 @@ static int q6apm_dai_close(struct snd_soc_component *component,
 	struct q6apm_dai_rtd *prtd = runtime->private_data;
 
 	if (prtd->state) {
-		/* only stop graph that is started */
+		/*
+		 * Only stop graph that is started. The stop returns the capture
+		 * buffers; mark the stream stopped so they are not queued again.
+		 */
+		prtd->state = Q6APM_STREAM_STOPPED;
 		q6apm_graph_stop(prtd->graph);
 		q6apm_free_fragments(prtd->graph, substream->stream);
 	}

base-commit: d496a20e49f7b4fe3c376e9364d70e107600b9a4
