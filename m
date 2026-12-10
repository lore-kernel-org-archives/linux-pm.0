Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903899;
	b=B63aoIyulvTa9CnFnCf56Q+BAQaz4nwFm4pIzs8T6uIhma4bRTDIrzOqgoRfAtY20/0e
	 Phhg8S/KSrlPjNFeW0uWy78LvXUFXCgSpqPIjGLEzgegNqmV16aHwjZ80vo/aKLza+hST
	 1KDvGnKNWKdq2bdPGefnyNE40YJMxHn2MmY1ymXczNhs12I/DcDXRZ0cvSFwfsf28ftrS
	 bEFDt8evlmDgoRqGpmIUjyGq/dVEfsm9pu8DXG27xGzjYuqpYv3tUCtvsjV3Wttd4BxnH
	 2aUS0RDp11QGFpzK+EpQqJ+Q+PnuHRyafGHW/s9lxpwEdMzlb/cV9XW5Y23hxCnPY8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903899;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=vIYwTzXDX4MSDh35YmBpp8rxN9vG1469y+1amvUoREk=;
	b=XRsLB19kcV7q/Ixlpn3rKnPzdqw2u1VE1IGb8lkpCF6ekDZ0PQu1msx+mRAhxpPO3isd
	 PjbWsiwDSukHAus+xBgWaBF5BCOs3yvJ7n8tPs3HfHHn2esYTk+AebBqFwDcHC7dtm3Le
	 VeQhqFRZjVJKiqLY3blHYQdhJPzwSoMhDqn9T0klWqxK2IK5TENB6Xvxt1s4nIDpmDImI
	 q56sAZrrifawxNVFwa2L+NKvrC0dwso3Et9bbH4GskHg2pjvs0sTgWUXeJd59+umDDNAZ
	 tLja2RE4YOhZu9Er+grIqXxkmN2k+hSnYPcx5aML1TZA/Yp7Y7BBJYNKAi3t6cYyggA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=I+tssgq5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=W240lJxk;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE377606A31D
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE377606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=I+tssgq5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=W240lJxk
Date: Thu, 10 Dec 2026 11:58:15 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903897;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vIYwTzXDX4MSDh35YmBpp8rxN9vG1469y+1amvUoREk=;
	b=I+tssgq5CNa0bkEqqJYSxBOsKMQJup+Rx8Kph8zVB11WLvbexwTWPflzwFiGuD/kfBH9u2
	rc9eVxL8wghl0cQQ59dUFXew2VDoomc7CuTNkvCQMWRp15B5OEkPwYRj5O96sVMFX5AbL/
	3yhQ7GV6dVMHCGtvcehLB6CbURNL4qY7FIu0Wl4fcqNo2Go1WlGXmC4t1akLHoewd60WU0
	22QRMwA+1nFrJvDt3uRXNfMs7ipVaOXbnNBOmj1j2J47L2eAYgWt6FUxvy9y3WbQoKVT+n
	DTusEfLqqhBckkEtqa6aeADrh0obTgyFWQ8tGH0a/DYYIbCc21lOA8b0cfvI5g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903897;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vIYwTzXDX4MSDh35YmBpp8rxN9vG1469y+1amvUoREk=;
	b=W240lJxk/IhTACxhU6SWb95+bEgy4jreylZy8G4nqKdyzC3zBElMCbOPYKzS9jrfckZt3E
	UQFDOVgOqu64W5Cw==
From: "thermal-bot for Brian Norris" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: runtime: Reduce *_autosuspend()
 choices in doc Examples
Cc: Brian Norris <briannorris@chromium.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To:
 <20261203114105.5.I33ca30b070ca4c376862e25838e9dc7e1d182fac@changeid>
References:
 <20261203114105.5.I33ca30b070ca4c376862e25838e9dc7e1d182fac@changeid>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690389568.2286038.4625606027191121101.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     5d8d6fda2369789e8c1a23229a449f4fbfd02b6b
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//5d8d6fda2369789e8c1a23229a449f4fbfd02b6b
Author:        Brian Norris <briannorris@chromium.org>
AuthorDate:    Thu, 03 Dec 2026 11:41:06 -08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 20:32:34 +01:00

PM: runtime: Reduce *_autosuspend() choices in doc Examples

Section 10 of Documentation/power/runtime_pm.rst previously split "Basic
I/O" and "Autosuspend I/O" into separate subsections solely because
autosuspend drivers used pm_runtime_put_autosuspend() instead of
pm_runtime_put().

Now that pm_runtime_put() updates power.last_busy, we're recommending
using it instead of its *_autosuspend() counterpart, and so both cases
follow the same pattern. Fold the autosuspend behavior into "Basic I/O"
and drop the redundant "Autosuspend I/O" subsection.

Similarly, simplify the interrupt handler example, as there's no need to
consider the put() vs put_autosuspend() difference.

Signed-off-by: Brian Norris <briannorris@chromium.org>
Link: https://patch.msgid.link/20261203114105.5.I33ca30b070ca4c376862e25838e9=
dc7e1d182fac@changeid
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 Documentation/power/runtime_pm.rst | 48 ++++++-----------------------
 1 file changed, 10 insertions(+), 38 deletions(-)

diff --git a/Documentation/power/runtime_pm.rst b/Documentation/power/runtime=
_pm.rst
index 88fdb0f..d676c8a 100644
--- a/Documentation/power/runtime_pm.rst
+++ b/Documentation/power/runtime_pm.rst
@@ -1154,9 +1154,11 @@ ensure the device is active by calling pm_runtime_resu=
me_and_get() or similar.
 Basic I/O
 ~~~~~~~~~
=20
-For devices without autosuspend, work completion is signaled with
-pm_runtime_put(), which drops the usage counter and queues an asynchronous i=
dle
-check once the counter reaches zero:
+Work completion is signaled with pm_runtime_put(), which updates the
+last-access timestamp, drops the usage counter, and asynchronously requests =
an
+idle check and suspension (respecting any configured autosuspend delay) once
+the counter reaches zero.  It works for both autosuspend and non-autosuspend
+devices:
=20
 .. code-block:: c
=20
@@ -1172,44 +1174,14 @@ check once the counter reaches zero:
 		ret =3D foo_hardware_transfer(priv, buf, count);
=20
 		/*
-		 * Drop usage counter and request asynchronous idle check (and
-		 * suspend, if possible).
+		 * Update last_busy, drop usage counter, and request
+		 * asynchronous (auto)suspend if the counter reaches zero.
 		 */
 		pm_runtime_put(priv->dev);
=20
 		return ret;
 	}
=20
-Autosuspend I/O
-~~~~~~~~~~~~~~~
-
-For devices using autosuspend, work completion is signaled with
-pm_runtime_put_autosuspend(), which drops the usage counter and defers
-suspension until the autosuspend delay expires:
-
-.. code-block:: c
-
-	int foo_do_transfer(struct foo_priv *priv, void *buf, size_t count)
-	{
-		int ret;
-
-		ret =3D pm_runtime_resume_and_get(priv->dev);
-		if (ret < 0)
-			return ret;
-
-		/* Access hardware registers or perform data transfer... */
-		ret =3D foo_hardware_transfer(priv, buf, count);
-
-		/*
-		 * Drop the usage counter and schedule an autosuspend once
-		 * the delay expires. Note that pm_runtime_put_autosuspend()
-		 * updates the last-access timestamp automatically.
-		 */
-		pm_runtime_put_autosuspend(priv->dev);
-
-		return ret;
-	}
-
 Synchronous Completion
 ~~~~~~~~~~~~~~~~~~~~~~
=20
@@ -1280,10 +1252,10 @@ using pm_runtime_get_if_in_use() or pm_runtime_get_if=
_active():
=20
 		/*
 		 * Release the reference acquired by pm_runtime_get_if_active().
-		 * For autosuspend devices, use pm_runtime_put_autosuspend();
-		 * for non-autosuspend devices, use pm_runtime_put().
+		 * pm_runtime_put() updates last_busy and respects autosuspend
+		 * when enabled.
 		 */
-		pm_runtime_put_autosuspend(priv->dev);
+		pm_runtime_put(priv->dev);
=20
 		return ret;
 	}
