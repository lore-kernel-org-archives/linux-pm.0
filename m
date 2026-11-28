Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.147.23.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795894302;
	b=YPauSnwOr8aNmDUQ5jzeJI40canxcXxqXuQgTDTrjobLrUIqHjBcOOMBuYw56Z+WWZqo
	 OUT01xyDrcicD6tArzupqUtoZtjywUbHS7sbFyZ+PNlHwTXpewuLANn0o5IoFov/Edv3F
	 5WfdsNJBmlzzg3q5BSXBNyZMhaHG9OZdZy7He7s/95ZC5WXn7M2BEMPvxIBUrsXf2PruF
	 XiUdbxX+oJ0GWeQGPd4s7yE67HPL4djBQHS0SdXCwJ1CIKM9rNR1tMOAfpiYpT6qTFrVj
	 y4EWHfHDwbJQe9m0gMn2z2e8mlcsOzoJoNYycVBZ0+VkJWazKmgBdz/0tFF/lqLBU+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795894302;
	h=DMARC-Filter:Received:X-Original-SENDERIP:X-Original-MAILFROM:
	 Received:X-Original-SENDERIP:X-Original-MAILFROM:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OcfgPos7iqeEpnZPnNPWYsk2G8nHlCG1vsI3FbVSKEI=;
	b=Yh54M+BvKiq/heGiLppk4cqpvgb+bB12n6TQQUQz+hWG1xa0GRuKIZj6uC1dN2QSlTPb
	 1E8D4iSeicSPkqpvb16E0llP6WWFG6N2F3+xHCfh1PJJxSU5/8IHM77edI4wytiFF/9e/
	 0qZGtMtdzYlT9TekzKet2Ctl9A0ILkCIgv5tJ2P3r9il5iJ8rOMHChse16DSzOev2ngPa
	 MCSZZj/HPzG3vF3xvDYRZBngvYjcFJi5JkVvCSWbC6JVgITF1y6V8oa6NRXvh9UJdKvw6
	 083LkQRsaV32Fs1kqHQzSVUzInwIPBzRDEccJqqPznfTIwFHPCVJ70gTpwAFmyp2L8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lge.com;
	spf=pass smtp.mailfrom=lge.com;
	arc=none smtp.remote-ip=156.147.23.51
Received: from lgeamrelo11.lge.com (lgeamrelo11.lge.com [156.147.23.51])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8DE606A327
	for <linux-pm@vger.kernel.org>; Sat, 28 Nov 2026 19:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE8DE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lge.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lge.com
Received: from unknown (HELO lgeamrelo02.lge.com) (156.147.1.126)
	by 156.147.23.51 with ESMTP; 29 Nov 2026 04:31:33 +0900
X-Original-SENDERIP: 156.147.1.126
X-Original-MAILFROM: trieu2.huynh@lge.com
Received: from unknown (HELO trieu2-huynh-trieuhpn-ubuntu24.bee-live.svc.cluster.local) (10.159.39.62)
	by 156.147.1.126 with ESMTP; 29 Nov 2026 04:31:32 +0900
X-Original-SENDERIP: 10.159.39.62
X-Original-MAILFROM: trieu2.huynh@lge.com
From: Nhat-Trieu Huynh-Pham <trieu2.huynh@lge.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
	Len Brown <lenb@kernel.org>,
	Pavel Machek <pavel@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Nhat-Trieu Huynh-Pham <trieu2.huynh@lge.com>
Subject: [RFC PATCH 2/6] PM: hibernate: share compression record helpers
Date: Sun, 29 Nov 2026 04:31:23 +0900
Message-ID: <20261128193127.16638-3-trieu2.huynh@lge.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128193127.16638-1-trieu2.huynh@lge.com>
References: <20261128193127.16638-1-trieu2.huynh@lge.com>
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

Move the hibernation compression algorithm names (COMPRESSION_ALGO_LZO,
COMPRESSION_ALGO_LZ4) and compressed record sizing macros (UNC_*, CMP_*,
bytes_worst_compress()) into kernel/power/power.h so snapshot.c and
swap.c can share them.  Also factor out write_compressed_record() from
save_compressed_image() in kernel/power/swap.c so an upcoming direct
compressed writer can reuse the same bounce-page write loop.

No functional change.

Signed-off-by: Nhat-Trieu Huynh-Pham <trieu2.huynh@lge.com>
---
 kernel/power/hibernate.c |  3 ---
 kernel/power/power.h     | 20 ++++++++++++++++
 kernel/power/swap.c      | 52 +++++++++++++++++++---------------------
 3 files changed, 45 insertions(+), 30 deletions(-)

diff --git a/kernel/power/hibernate.c b/kernel/power/hibernate.c
index 2bbfd7ffafe5..535509804f57 100644
--- a/kernel/power/hibernate.c
+++ b/kernel/power/hibernate.c
@@ -769,9 +769,6 @@ static int load_image_and_restore(void)
 	return error;
 }
 
-#define COMPRESSION_ALGO_LZO "lzo"
-#define COMPRESSION_ALGO_LZ4 "lz4"
-
 /**
  * hibernate - Carry out system hibernation, including saving the image.
  */
diff --git a/kernel/power/power.h b/kernel/power/power.h
index 75b63843886e..67b3a982950b 100644
--- a/kernel/power/power.h
+++ b/kernel/power/power.h
@@ -61,6 +61,8 @@ asmlinkage int swsusp_save(void);
 /* kernel/power/hibernate.c */
 extern bool freezer_test_done;
 extern char hib_comp_algo[CRYPTO_MAX_ALG_NAME];
+#define COMPRESSION_ALGO_LZO "lzo"
+#define COMPRESSION_ALGO_LZ4 "lz4"
 
 /* kernel/power/swap.c */
 extern unsigned int swsusp_header_flags;
@@ -105,6 +107,24 @@ static struct kobj_attribute _name##_attr = {	\
 	.show	= _name##_show,			\
 }
 
+/*
+ * Bytes we need for compressed data in worst case. We assume(limitation)
+ * this is the worst of all the compression algorithms.
+ */
+#define bytes_worst_compress(x) ((x) + ((x) / 16) + 64 + 3 + 2)
+
+/* We need to remember how much compressed data we need to read. */
+#define CMP_HEADER	sizeof(size_t)
+
+/* Number of pages/bytes we'll compress at one time. */
+#define UNC_PAGES	32
+#define UNC_SIZE	(UNC_PAGES * PAGE_SIZE)
+
+/* Number of pages we need for compressed data (worst case). */
+#define CMP_PAGES	DIV_ROUND_UP(bytes_worst_compress(UNC_SIZE) + \
+				CMP_HEADER, PAGE_SIZE)
+#define CMP_SIZE	(CMP_PAGES * PAGE_SIZE)
+
 /* Preferred image size in bytes (default 500 MB) */
 extern unsigned long image_size;
 /* Size of memory reserved for drivers (default SPARE_PAGES x PAGE_SIZE) */
diff --git a/kernel/power/swap.c b/kernel/power/swap.c
index 7e43731414e1..09eb3843dffe 100644
--- a/kernel/power/swap.c
+++ b/kernel/power/swap.c
@@ -530,24 +530,6 @@ static int swap_writer_finish(struct swap_map_handle *handle,
 	return error;
 }
 
-/*
- * Bytes we need for compressed data in worst case. We assume(limitation)
- * this is the worst of all the compression algorithms.
- */
-#define bytes_worst_compress(x) ((x) + ((x) / 16) + 64 + 3 + 2)
-
-/* We need to remember how much compressed data we need to read. */
-#define CMP_HEADER	sizeof(size_t)
-
-/* Number of pages/bytes we'll compress at one time. */
-#define UNC_PAGES	32
-#define UNC_SIZE	(UNC_PAGES * PAGE_SIZE)
-
-/* Number of pages we need for compressed data (worst case). */
-#define CMP_PAGES	DIV_ROUND_UP(bytes_worst_compress(UNC_SIZE) + \
-				CMP_HEADER, PAGE_SIZE)
-#define CMP_SIZE	(CMP_PAGES * PAGE_SIZE)
-
 /* Default number of threads for compression/decompression. */
 #define CMP_THREADS    3
 static unsigned int hibernate_compression_threads = CMP_THREADS;
@@ -723,6 +705,26 @@ static int compress_threadfn(void *data)
 	return 0;
 }
 
+/*
+ * @record must be backed by a PAGE_SIZE-padded buffer (CMP_SIZE); trailing
+ * bytes on the last page are ignored by the reader, which uses @len.
+ */
+static int write_compressed_record(struct swap_map_handle *handle,
+				   void *bounce, const void *record, u32 len,
+				   struct hib_bio_batch *hb)
+{
+	unsigned int off;
+	int ret;
+
+	for (off = 0; off < CMP_HEADER + len; off += PAGE_SIZE) {
+		memcpy(bounce, record + off, PAGE_SIZE);
+		ret = swap_write_page(handle, bounce, hb);
+		if (ret)
+			return ret;
+	}
+	return 0;
+}
+
 static int save_compressed_image(struct swap_map_handle *handle,
 				 struct snapshot_handle *snapshot,
 				 unsigned int nr_to_write)
@@ -903,15 +905,11 @@ static int save_compressed_image(struct swap_map_handle *handle,
 			 * any garbage at the end will be discarded when we
 			 * read it.
 			 */
-			for (off = 0;
-			     off < CMP_HEADER + data[thr].cmp_len;
-			     off += PAGE_SIZE) {
-				memcpy(page, data[thr].cmp + off, PAGE_SIZE);
-
-				ret = swap_write_page(handle, page, &hb);
-				if (ret)
-					goto out_finish;
-			}
+			ret = write_compressed_record(handle, page,
+						      data[thr].cmp,
+						      data[thr].cmp_len, &hb);
+			if (ret)
+				goto out_finish;
 		}
 
 		wait_event(crc->done, atomic_read_acquire(&crc->stop));
-- 
2.43.0

