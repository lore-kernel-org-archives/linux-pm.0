Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903826;
	b=29hj92MTYYw8BKM9EQHq1n3VldOC/IEQ98IQUUuOTeQhtxCGs57P7PPeNvuNi9C7l2WX
	 4agjh6aRm+5qBpaYwPhRiLC/Si0vL96PVeLp6XgNVWhqJSi0UcgJKdsadXwIs57msLrZp
	 2m++Sl5WZiyaepltYuMIJHUm6Tua7p6jLrAjQbmOtLXoQkl2d8cnamwkoGmSVmvjgIOx9
	 A75LqJ1+cCpEUpU9nAXUc4Xlq6pI7fO77BoN0Q0bOWPUPNfosw0aFdpgHxdMdOsYRlYYe
	 aBOe26tGe4OKnDgpm7fGdqAHIj/a8qMMyLWAlloCVaRZtTacmfoQupx3/caSMMglCmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903826;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=qttXK5J/SQiltgnluDfhdV/xzNykcqwr0CsAk3yVb8I=;
	b=SaJvjs+bNfSGhkYIg3Qr1rvO71NprCocMjJV0fLKE5EyQbLaURX0m/NhnX6Zl475VHFC
	 m7PaVvb3TGbEud2Fjr9e/TKH1g29s9Iz//NIWSWJ7GvSBRbpWyqer2sIRntRY/mGorr/E
	 kUVBCahmQcO+kAWyGawusLHk/vMWhhtJxCZc9jIBQDxjE58dKvxCg2l6XiGDAXMmi+abp
	 W+P3kTIP4pn5QH++XiY2F2Nx0BGaPtRa2KbRvHE2BUB6sC3BCvPdaZuaRvb15t7eX1QI7
	 xl1RX9sdfqE2jRx0J+zCv5SutlWauulIC6Ry4WiqCuDrQO02gxjDsnth68+Qv4zoFQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ah1x83y5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tnLSLu2R;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C7F60A3813
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17C7F60A3813
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ah1x83y5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=tnLSLu2R
Date: Thu, 10 Dec 2026 11:57:02 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903824;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qttXK5J/SQiltgnluDfhdV/xzNykcqwr0CsAk3yVb8I=;
	b=ah1x83y56jlw1Y/SzDxdCHolJ3b5PbjHeKJs32OSU5fm1sVPtGsoZCN3+bUnypUzDCVvSA
	K7AVvXScHErSrHWes5Z0C2TvpUgqLe4DR1Ki1+UITPZzDrID6aTzGQNj+f+QzadSIACAR1
	fpYC94660916p5LNOrAZLUnPRgEGupFdDQgq0JsXwXbcRyDtJmFlMT4eLeq7dNCz5JmGN3
	7FohgnWCEBCL9clC21awz8Tt1MatWCdCa8ZgfRYeM+2y3qEYlSdkqbYvvnYPLUl6exVPy9
	VYmAXanYyMOvw4a0lF5hJ9B0+CoFM9I+AduBgDIusawQdr9wVvPd6u17L9W1kA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903824;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=qttXK5J/SQiltgnluDfhdV/xzNykcqwr0CsAk3yVb8I=;
	b=tnLSLu2RUBycc2THLq622I3Tkya+wQ/dpF9biUAmfNS0nDGjNCPlgOMUOqrLyKs9vDOAch
	KNOkyYrDhDvfCoAg==
From: "thermal-bot for Julius Bairaktaris" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/qcom/tsens: Do not arm
 a threshold outside the trip range
Cc: Julius Bairaktaris <julius@bairaktaris.de>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261206230508.629715-1-julius@bairaktaris.de>
References: <20261206230508.629715-1-julius@bairaktaris.de>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690382273.2286038.8900338963910164090.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     2a8c260939f30e36c0b88bdbc4128296d4139889
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//2a8c260939f30e36c0b88bdbc4128296d4139889
Author:        Julius Bairaktaris <julius@bairaktaris.de>
AuthorDate:    Mon, 07 Dec 2026 00:05:08 +01:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 17:42:51 +01:00

thermal/drivers/qcom/tsens: Do not arm a threshold outside the trip range

tsens_set_trips() clamps both bounds of the window to trip_min_temp and
trip_max_temp and always enables the upper and lower interrupts. With
no trip below the temperature the thermal core passes -INT_MAX, which
becomes trip_min_temp: 0 C on IPQ8074 and IPQ5332, -40 C on the IPs
with ADC-coded thresholds (v0, v0.1 and v1). Once the temperature is
below that value, the lower interrupt is asserted. The threaded handler
calls thermal_zone_device_update(), the core computes the same window,
thermal_zone_set_trips() returns early because nothing changed, and the
level interrupt fires again. The same happens on the upper side, from
trip_max_temp up to a trip above it.

On an IPQ8074 with the lower threshold of one sensor written above its
temperature, the uplow interrupt fired 42555 times in 5 seconds, and
the handler neither moved the threshold nor masked the interrupt.

Arm a bound only when it lies inside trip_min_temp..trip_max_temp, and
disable the interrupt of that side otherwise. -INT_MAX and INT_MAX ask
for no event. A trip outside the range is no longer signalled by an
interrupt and is seen only when the zone is polled; until now it was
reached only through the interrupt storm.

Fixes: 634e11d5b450 ("drivers: thermal: tsens: Add interrupt support")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261206230508.629715-1-julius@bairaktaris.de
---
 drivers/thermal/qcom/tsens.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/thermal/qcom/tsens.c b/drivers/thermal/qcom/tsens.c
index bca3fb1..2e995e6 100644
--- a/drivers/thermal/qcom/tsens.c
+++ b/drivers/thermal/qcom/tsens.c
@@ -755,6 +755,7 @@ static int tsens_set_trips(struct thermal_zone_device *tz=
, int low, int high)
 	struct tsens_irq_data d;
 	unsigned long flags;
 	int high_val, low_val, cl_high, cl_low;
+	bool high_en, low_en;
 	u32 hw_id =3D s->hw_id;
=20
 	if (tsens_version(priv) < VER_0_1) {
@@ -770,6 +771,17 @@ static int tsens_set_trips(struct thermal_zone_device *t=
z, int low, int high)
 	cl_high =3D clamp_val(high, priv->feat->trip_min_temp, priv->feat->trip_max=
_temp);
 	cl_low  =3D clamp_val(low, priv->feat->trip_min_temp, priv->feat->trip_max_=
temp);
=20
+	/*
+	 * A bound outside trip_min_temp..trip_max_temp, such as -INT_MAX or
+	 * INT_MAX when there is no trip on that side, is not armed. A clamped
+	 * threshold would fire at a temperature the thermal core does not see
+	 * as a crossing: the window stays the same, set_trips() is not called
+	 * again, and the level interrupt stays asserted for as long as the
+	 * temperature is beyond the clamped value.
+	 */
+	high_en =3D cl_high =3D=3D high;
+	low_en  =3D cl_low =3D=3D low;
+
 	high_val =3D tsens_mC_to_hw(s, cl_high);
 	low_val  =3D tsens_mC_to_hw(s, cl_low);
=20
@@ -780,13 +792,14 @@ static int tsens_set_trips(struct thermal_zone_device *=
tz, int low, int high)
 	/* Write the new thresholds and clear the status */
 	regmap_field_write(priv->rf[LOW_THRESH_0 + hw_id], low_val);
 	regmap_field_write(priv->rf[UP_THRESH_0 + hw_id], high_val);
-	tsens_set_interrupt(priv, hw_id, LOWER, true);
-	tsens_set_interrupt(priv, hw_id, UPPER, true);
+	tsens_set_interrupt(priv, hw_id, LOWER, low_en);
+	tsens_set_interrupt(priv, hw_id, UPPER, high_en);
=20
 	spin_unlock_irqrestore(&priv->ul_lock, flags);
=20
-	dev_dbg(dev, "[%u] %s: (%d:%d)->(%d:%d)\n",
-		hw_id, __func__, d.low_thresh, d.up_thresh, cl_low, cl_high);
+	dev_dbg(dev, "[%u] %s: (%d:%d)->(%d%s:%d%s)\n",
+		hw_id, __func__, d.low_thresh, d.up_thresh,
+		cl_low, low_en ? "" : " off", cl_high, high_en ? "" : " off");
=20
 	return 0;
 }
