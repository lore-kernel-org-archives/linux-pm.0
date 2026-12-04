Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400348;
	b=lXyBZSQKYw08q35ECiY14DPi5T41aOE48faaL4O1uvExBwLOgqn85XELsbsZy6urxEsH
	 RxLYlOTLbqxR+9OM8/MvGGqJC9HB6voHefTIsydeaF+IbXgiK21RmnhjTsJFyDQ0nDUbw
	 U9MaKpzb9gzIh21Zu/ACgARxNRGzLm7dNE8rtYcOW5cYqaB31CV2Tc9KTxxXJKbF9B6Kv
	 2cOdtOrTvDdfCHUrz1n0qhbBYUojCjhYTR1neqhrMmizU6l+FOUys6FE5C0V+qfZx9LzU
	 sMBA/y1mQeBfHxlTc25lYAYx7yN2QWaioVKv5svDM/1KrOEfd7XK1+Wova5AeNKE5ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400348;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 Organization:MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=Ces9MR3oIr8ogl52pVtSVcGLT5TedB2izpXVHfYJ0k4=;
	b=A/AZi43EGh3GrQkrLzGKuMwtq0tKW74kIbSdu4RIpGUtQmhdoL/zSlXB4lWtWseZ6O/j
	 Ox1887dLu9zY+lO0YQ/eFkV/1X8/ZAlf3GytFNrZoKEgO3VN8bUSA2osYnFaIWlKP03Nf
	 iRE+zi+dpDsnXTIuHmQVWG0jMcZiJY9dGWrbR6c2m0Wy7GCYOo6puFnWRIvGuhyXJvdL0
	 JUn7V5NDlm0fB++alS9IZOlKk0eRMDKlTKfJJscDSYqwjXQCxHiEZebUpow0ri87ZYuQR
	 2X6w/y3m9Ky4BWAZqzeh2OotPqdwIT+pfi8CurL4edHFf2LnGp2+n0Ak0l5QtLFJxAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lu4P7bL4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A26B606A322;
	Fri,  4 Dec 2026 16:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lu4P7bL4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B9DB1F00897;
	Fri,  4 Dec 2026 16:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796400347;
	bh=Ces9MR3oIr8ogl52pVtSVcGLT5TedB2izpXVHfYJ0k4=;
	h=From:To:Cc:Subject:Date;
	b=Lu4P7bL4b7Zf/lUk3yYHBRvwz9NCFBzCSm0WsWUQZUcRcDvyCG9z1RuNKzfsVZk8B
	 TkWtlu4eM3yEW/U2EIPi+NEW/9dH/xMCCRUmIA01HCRtbz5IJ2LMUNNprMLtXBFVla
	 aj0rdrLnGsuWpzVBgBJqrFNtBWOE9jywAdfep4lQQFANoE70fpLZkf1izGs4Q2jkf6
	 qYumWzjX7nMqpCROTa2KJeboB5dSl+YaAvdD4INm6UNxAT5sEUmbRFgCBTsQkmh0wJ
	 CO7GUFPZ7+JqHCQS0pZgNA6+2xUv60hmGUx+wflOGTquCsCprPsDyGSSnCO3W8KGkW
	 FdxlloQLl3Bow==
From: "Rafael J. Wysocki" <rafael@kernel.org>
To: Linux PM <linux-pm@vger.kernel.org>
Cc: Linux Driver Core Development <driver-core@lists.linux.dev>,
 Brian Norris <briannorris@chromium.org>,
 Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Subject:
 [PATCH v1] PM: runtime: Check refcount value in pm_runtime_release_supplier()
Date: Fri, 04 Dec 2026 17:05:44 +0100
Message-ID: <6056379.DvuYhMxLoT@rafael.j.wysocki>
Organization: Linux Kernel Development - Intel
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

From: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>

If the device link's rpm_active refcount becomes saturated or
underflows, the loop in pm_runtime_release_supplier() will continue
until the supplier's usage_count goes down to 0, but that may allow
the supplier to suspend when it is in use for reasons other than the
consumer dependency.

To avoid that, check the refcount value, expected to always be greater
than 0 when read as an int, and break out of the loop immediately when
it becomes invalid, instead of checking the supplier's usage counter.

Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/base/power/runtime.c |   10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

--- a/drivers/base/power/runtime.c
+++ b/drivers/base/power/runtime.c
@@ -334,13 +334,13 @@ void pm_runtime_release_supplier(struct
 	pm_runtime_mark_last_busy(supplier);
 
 	/*
-	 * The additional power.usage_count check is a safety net in case
-	 * the rpm_active refcount becomes saturated, in which case
-	 * refcount_dec_not_one() would return true forever, but it is not
-	 * strictly necessary.
+	 * The rpm_active refcount value check is a safety net in
+	 * case it becomes saturated or underflows, which would cause
+	 * refcount_dec_not_one() to return true forever.  A valid
+	 * rpm_active value cast to an int is always greater than 0.
 	 */
 	while (refcount_dec_not_one(&link->rpm_active) &&
-	       atomic_read(&supplier->power.usage_count) > 0)
+	       (int)refcount_read(&link->rpm_active) > 0)
 		pm_runtime_put_noidle(supplier);
 }
 



