Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326904;
	b=yW6WnRafpJXM36XZXv8pty8N+CLumXVVonDa7JtDLjSNpHcvg/7r47YE4FHjdHp5KmNF
	 lHtcJ1MZmqZ8/MZSBjy27ZQMj3NCwHolSYTd5e6y9IuLKdlZPANzPibf3wqinwRg1BY55
	 9w2iDFy9OP3pMEaZ3qqZe054PWYz2inQeLI9CUcUoNLeBGj/TcVG7rzAI1EJzEj6O5fwA
	 Lfmn6pxxMfaen4KXIhE78lPaAepqK0bQ1+Jl6iVr/HrBP0qE8fnKSSS9j5AkQ6C3XG5rf
	 TlEwZljz4/XlJy2we1WN+rBzWc1OTtdm3C9rc4LD2T4Kqoq0DX8hcVUtvYN1/f7svlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0uZvWeySSqHMCioD8i+hU+/WRJ9z/9cpg2Lsk+xOBTM=;
	b=lDdbiflCzoWh67i6XHwoAaEmSuQZlfsL8aQhW9guXEzzRpynYIKvmhmj8cfnMjTzMUCV
	 GCtPiv5dNLdRMoLELataPUEuxB0ZjUagNsIVLY49Z/zFI5CWmSwQmSa06KgTnHQo250Rx
	 qIH3I5BoQoxP7+t3/WZDvOLvsZD60pwip1VUM90Tlql9IKCN2vi+xjDVeUhZpbktitP1P
	 xWzYKqqzEwkM0B4VOfIq5DXNzE+VKrBtCIcpXx9YNNtbDyZapQ5gu6qgN/R0qJHwNG119
	 BHfWthL8fAFmRu+nrSdDNDQjvJJWOPsODQvZn1BecTFBOqhZG2+aEmHBQ8nt9Ui0UiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="d/jt+xma";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB1860A3826
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 19:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DB1860A3826
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=d/jt+xma
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385d8a00598so147513eec.1
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 11:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796326903; x=1796931703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0uZvWeySSqHMCioD8i+hU+/WRJ9z/9cpg2Lsk+xOBTM=;
        b=d/jt+xmaokh1BZ/+NbXTHcJMXEarfiIiw6V2uoLvrfuu/EsSeujAXWyWEAXPm89nia
         e3rTqiLZtMNmfUqBsDsJdl4Hs3EakmhQYngWs3szRaD6ULf8KkM9TGnEn9CIjduvR6ZN
         cM3gCsmZqqDeJffHKJ9EhxLf+FrmAoZbNNHw4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326903; x=1796931703;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0uZvWeySSqHMCioD8i+hU+/WRJ9z/9cpg2Lsk+xOBTM=;
        b=mhZ/2EIsmvNVIF6aHbyaq5wHG4s88PbImBpEhiblYukdcvg+kppL+TuKOFM2SUTTbr
         loVkvpRMxvn8ZRtSWmn2/kjKEjvC9imAYnxxvY0Gqa14/FKOOXOnJwULfUTc8GfQD9Qq
         GcZaukTHOQNP7lqkmqBmJ4kLMVIwE1rhoEsSLBUYLTGixRVe8tQl9qkxWEOYBGb78Sy3
         qaM8uZOQNgoTXgYTxXDqFgIB8RxU37J5oTv+jYOmZebez3vuulzlnppGn8NT2zkmEN24
         R+J0TCxUGW8RB0Hz7/+83zCQW4FHg+iFacEFxKKIy/xMxeFlwJ6yaOsmo5qCgN1+IMUk
         B6rA==
X-Gm-Message-State: APuU4Z9fTAumzr1Swuc/ECow+8rJljKjz9tGzRiwLkRqp9eKDYQlhxIR
	i0riXY3m1kNI14NmbbzTcVpicp5onhGp1SIpMG00LfDAeugMK0gXkNsDE6rYcy22HQ==
X-Gm-Gg: AZFdTZfZcxsApXLRLD2EBQcCQb/Y9v98ZH6osd1Lk2bGaqvT8Sq9BZMVS83lyrtnPej
	e4VHWeD6Ps3wDGzcQ3mGFy0qwaKJsKClKXPQXCkS4FsJCw2UzCGrTlJf4QcQIKlH+n6mi4H0vYu
	05TJXFnM7VLJfh/3Y6a13nssxk9pCGHw/l4irvXmH6dHqjwrIx58Y2YWQWWtrPgRHIaEZCkcQa+
	ehh4ZAxCJyPCc+ONX+iGOEcryxjEe+q1PdjKmrr2OIqUWpG92zJCNJ5Eti5WrQPXEUQzPbqyFig
	5RLgfBiRgWrS00DCavV3uMDGsqUCTsFU56iKnHP7Aru7Pb14MtdS+TKrL6ek7DGGFq6rJCjkLs5
	7bQ+p1DS8pWYXwPwkf1oAZtfiUigByLHsJXhRiTCgXktVvhNiz5F+RGDAEu9XcJNJdzPBl2vT+d
	4orFdmX3cUDT98Grr6XbJM4KU4CLSSBueD4zcr/btTD1Wg5VdgToCdqYz9Vd1zEeDE77pMwY9kD
	KREk/7/7Ck+JnIg8H9Xyzx/QeQA+syqQV6VzJ8NmbOC2eMLRAEI40oqZnjxtynZ8jU6XrVEDNeN
	lZJOQvC/utJwBhUwDbFPZGyGI6AcdkL7uklmPE9NIjZlU3UUUgT+TslJBYOQs3tgAMF1AEgr2o2
	ctA2ZHNEhT+kF
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr31098476eec.5.1796326903095;
        Thu, 03 Dec 2026 11:41:43 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:4525:1fcf:d79:44a0])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-386aaae4960sm94740299eec.18.2026.12.03.11.41.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 11:41:42 -0800 (PST)
From: Brian Norris <briannorris@chromium.org>
To: "Rafael J. Wysocki" <rafael@kernel.org>
Cc: linux-pm@vger.kernel.org,
	driver-core@lists.linux.dev,
	Alan Stern <stern@rowland.harvard.edu>,
	Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
	Brian Norris <briannorris@chromium.org>
Subject: [PATCH 5/5] PM: runtime: Reduce *_autosuspend() choices in doc Examples
Date: Thu,  3 Dec 2026 11:41:06 -0800
Message-ID: <20261203114105.5.I33ca30b070ca4c376862e25838e9dc7e1d182fac@changeid>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203194116.2654103-1-briannorris@chromium.org>
References: <20261203194116.2654103-1-briannorris@chromium.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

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
---

 Documentation/power/runtime_pm.rst | 48 +++++++-----------------------
 1 file changed, 10 insertions(+), 38 deletions(-)

diff --git a/Documentation/power/runtime_pm.rst b/Documentation/power/runtime_pm.rst
index 88fdb0f80a52..d676c8a361e3 100644
--- a/Documentation/power/runtime_pm.rst
+++ b/Documentation/power/runtime_pm.rst
@@ -1154,9 +1154,11 @@ ensure the device is active by calling pm_runtime_resume_and_get() or similar.
 Basic I/O
 ~~~~~~~~~
 
-For devices without autosuspend, work completion is signaled with
-pm_runtime_put(), which drops the usage counter and queues an asynchronous idle
-check once the counter reaches zero:
+Work completion is signaled with pm_runtime_put(), which updates the
+last-access timestamp, drops the usage counter, and asynchronously requests an
+idle check and suspension (respecting any configured autosuspend delay) once
+the counter reaches zero.  It works for both autosuspend and non-autosuspend
+devices:
 
 .. code-block:: c
 
@@ -1172,44 +1174,14 @@ check once the counter reaches zero:
 		ret = foo_hardware_transfer(priv, buf, count);
 
 		/*
-		 * Drop usage counter and request asynchronous idle check (and
-		 * suspend, if possible).
+		 * Update last_busy, drop usage counter, and request
+		 * asynchronous (auto)suspend if the counter reaches zero.
 		 */
 		pm_runtime_put(priv->dev);
 
 		return ret;
 	}
 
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
-		ret = pm_runtime_resume_and_get(priv->dev);
-		if (ret < 0)
-			return ret;
-
-		/* Access hardware registers or perform data transfer... */
-		ret = foo_hardware_transfer(priv, buf, count);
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
 
@@ -1280,10 +1252,10 @@ using pm_runtime_get_if_in_use() or pm_runtime_get_if_active():
 
 		/*
 		 * Release the reference acquired by pm_runtime_get_if_active().
-		 * For autosuspend devices, use pm_runtime_put_autosuspend();
-		 * for non-autosuspend devices, use pm_runtime_put().
+		 * pm_runtime_put() updates last_busy and respects autosuspend
+		 * when enabled.
 		 */
-		pm_runtime_put_autosuspend(priv->dev);
+		pm_runtime_put(priv->dev);
 
 		return ret;
 	}
-- 
2.56.1.915.g69d5ec7298-goog

